
local SPEED_WHILE_EAT = tonumber(core.settings:get("movement_speed_crouch")) / tonumber(core.settings:get("movement_speed_walk"))
local EAT_DELAY = 1.61

local eat_anim_hud = {}
local last_eat_sound = {}

local function complete_eat(itemstack, player, pointed_thing)
	local itemname = itemstack:get_name()
	local def = core.registered_items[itemname]
	local hunger_points = core.get_item_group(itemname, "eatable")

	itemstack = core.do_item_eat(hunger_points, def._mcl_eat_replace_with, itemstack, player, pointed_thing)
	if core.get_item_group(itemname, "food") == 3 then
		mcl_hunger.play_drinking_sound(player)
	else
		mcl_hunger.play_eating_sound(player)
	end
	return itemstack
end

local function start_eat(itemstack, player, pointed_thing)
	if mcl_hunger.is_player_full(player) and not mcl_hunger.can_eat_when_full(player, itemstack) then
		return
	end
	if mcl_hunger.instant_eat then
		return complete_eat(itemstack, player, pointed_thing)
	else
		playerphysics.add_physics_factor(player, "speed", "mcl_hunger:eat_anim", SPEED_WHILE_EAT)
		mcl_player.start_prolonged_use(player, itemstack:get_name())
	end
end

local function get_sprite_pos(time)
	local offset = math.sin(2 * math.pi / 0.8 * time)
	local x = 0.5
	local y = 1 - 1/16 + offset / 64
	return {x = x, y = y}
end

local function get_sprite_scale(player)
	local info = core.get_player_window_information(player:get_player_name())
	local ar = info and info.size.x / info.size.y or 16 / 9
	return {
		x = -25,
		y = -25 * ar,
	}
end

local function hud_step(player, itemstack, time)
	local def = itemstack:get_definition()
	local wield_image = def.wield_image
	if not wield_image or wield_image == "" then
		wield_image = def.inventory_image
	end

	local pos = get_sprite_pos(time)

	if not eat_anim_hud[player] then
		eat_anim_hud[player] = player:hud_add({
			type = "image",
			scale = get_sprite_scale(player),
			alignment = {x = 0, y = 0},
			offset = {x = 0, y = -30},
			text = wield_image,
			position = pos,
			z_index = -200,
		})
		player:hud_set_flags({wielditem = false})
	else
		player:hud_change(eat_anim_hud[player], "text", wield_image)
		player:hud_change(eat_anim_hud[player], "position", get_sprite_pos(time))
	end
end

local function play_eat_anim_sound(user, itemname, hunger_points, item_def)
	if not (user and itemname and hunger_points and item_def) then
		return false
	end

	local foodtype = core.get_item_group(itemname, "food")
	if foodtype == 3 then
		-- Item is a drink, play drinking sound
		core.sound_play("survival_thirst_drink", {
			max_hear_distance = 6,
			gain = 0.75,
			pitch = mcl_util.float_random(0.95, 1.05),
			object = user,
		}, true)
		return
	end

	core.sound_play("mcl_hunger_bite", {
		max_hear_distance = 6,
		gain = 0.05,
		pitch = mcl_util.float_random(0.95, 1.05),
		object = user,
	}, true)
end

local function on_prolonged_use_step(player, itemstack, time)
	hud_step(player, itemstack, time)

	-- Eat animation sound
	local step = math.floor(time / 0.2)
	local last_step = last_eat_sound[player] or 0
	if step > last_step then
		last_eat_sound[player] = step
		local itemname = itemstack:get_name()
		local def = core.registered_items[itemname]
		local hunger_points = core.get_item_group(itemname, "eatable")
		play_eat_anim_sound(player, itemstack:get_name(), hunger_points, def)
	end

	if time > EAT_DELAY then
		mcl_player.finish_prolonged_use(player, mcl_player.prolonged_finish_reason.SUCCESS)
	end
end

local function hud_stop_eating(player)
	local hudid = eat_anim_hud[player]
	if not hudid then return end
	player:hud_set_flags({wielditem = true})
	player:hud_remove(hudid)
	eat_anim_hud[player] = nil
end

local function on_prolonged_use_finish(player, itemstack, reason)
	local replacement_stack
	if reason == mcl_player.prolonged_finish_reason.SUCCESS then
		local pointed_thing = mcl_util.get_pointed_thing(player)
		replacement_stack = complete_eat(itemstack, player, pointed_thing)
	end
	hud_stop_eating(player)
	last_eat_sound[player] = nil
	playerphysics.remove_physics_factor(player, "speed", "mcl_hunger:eat_anim")
	return replacement_stack
end

-- TODO: may cause redundant call to call_on_rightclick if on_place defined for food
local function maybe_append_to_use_callback(original, extra)
	if original then
		return function(itemstack, player, pointed_thing)
			local rc = original(itemstack, player, pointed_thing)
			if rc ~= nil then return rc end
			extra(itemstack, player, pointed_thing)
		end
	else
		return extra
	end
end

local function extra_use_callback(itemstack, player, pointed_thing)
	-- Call mcl_util.call_on_rightclick even in on_secondary_use in case we are pointing at entity
	local rc = mcl_util.call_on_rightclick(itemstack, player, pointed_thing)
	if rc then return rc end

	return start_eat(itemstack, player, pointed_thing)
end

core.register_on_mods_loaded(function()
	for name, def in pairs(core.registered_items) do
		if core.get_item_group(name, "food") ~= 0 then
			core.override_item(name, {
				-- FIXME: This is a workaround because core.item_place returns an itemstack, not nil,
				-- if nothing happened. This means there's not a good way to detect whether the rightclick
				-- was handled. So let's not call core.item_place if on_place was not defined for the item
				on_place = maybe_append_to_use_callback(rawget(def, "on_place"), extra_use_callback),
				on_secondary_use = maybe_append_to_use_callback(rawget(def, "on_secondary_use"), extra_use_callback),
				_mcl_on_prolonged_use_step = on_prolonged_use_step,
				_mcl_on_prolonged_use_finish = on_prolonged_use_finish,
			})
		end
	end
end)
