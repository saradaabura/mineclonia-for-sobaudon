local S = core.get_translator(core.get_current_modname())

-- local arrows = {
-- 	["mcl_bows:arrow"] = "mcl_bows:arrow_entity",
-- }

local GRAVITY = 9.81
local BOW_DURABILITY = 385

-- Charging time in microseconds
local BOW_CHARGE_TIME_HALF = 200000 -- bow level 1
local BOW_CHARGE_TIME_FULL = 500000 -- bow level 2 (full charge)
mcl_bows.BOW_CHARGE_TIME_HALF = 200000 / 1.0e6
mcl_bows.BOW_CHARGE_TIME_FULL = 500000 / 1.0e6

-- Factor to multiply with player speed while player uses bow
-- This emulates the sneak speed.
local PLAYER_USE_BOW_SPEED = tonumber(core.settings:get("movement_speed_crouch")) / tonumber(core.settings:get("movement_speed_walk"))

local BOW_MAX_SPEED = 3.0 * 20

function mcl_bows.shoot_arrow(arrow_item, pos, dir, yaw, shooter, power, damage, is_critical, bow_stack, collectable)
	local obj = core.add_entity({x=pos.x,y=pos.y,z=pos.z}, ItemStack(arrow_item):get_name().."_entity")
	if not obj or not obj:get_pos() then return end
	if power == nil then
		power = 1.0
	end
	local inaccuracy = nil
	if type(shooter) == "string" then -- Assume to be dispenser.
		inaccuracy = 6
		shooter = nil
	end
	local speed = power * BOW_MAX_SPEED
	local mob_shooter = shooter and not shooter:is_player ()
	local player_shooter = shooter and shooter:is_player ()

	if damage == nil then
		if mob_shooter then
			-- Randomize arrow damage by difficulty.
			damage = 2.0
			local bonus
				= mcl_util.dist_triangular (mcl_vars.difficulty * 0.11,
								0.57425)
			damage = damage + bonus
		else
			damage = 2.0
		end
	end
	local knockback = 0
	if bow_stack then
		local enchantments = mcl_enchanting.get_enchantments(bow_stack)
		if enchantments.power then
			damage = damage + (enchantments.power / 2) + 0.5
		end
		if enchantments.punch then
			knockback = knockback + enchantments.punch
		end
		if enchantments.flame then
			mcl_burning.set_on_fire(obj, math.huge)
		end
	end
	dir = mcl_bows.add_inaccuracy(dir, player_shooter and 1 or inaccuracy)
	obj:set_velocity({x=dir.x*speed, y=dir.y*speed, z=dir.z*speed})
	obj:set_acceleration({x=0, y=-GRAVITY, z=0})
	obj:set_yaw(yaw-math.pi/2)
	local le = obj:get_luaentity()
	le._shooter = shooter
	le._source_object = shooter
	le._damage = damage
	le._is_critical = is_critical
	le._startpos = pos
	le._knockback = knockback
	le._collectable = collectable
	le._itemstring = arrow_item
	local soundparam = {object=shooter, pos=not shooter and pos or nil, max_hear_distance=32}
	core.sound_play("mcl_bows_bow_shoot", soundparam, true)
	if shooter and shooter:is_player() then
		if le.player == "" then
			le.player = shooter
		end
		le.node = shooter:get_inventory():get_stack("main", 1):get_name()
	end
	return obj
end

local function get_arrow(player)
	local inv = player:get_inventory()
	local arrow_stack, arrow_stack_id
	for i=1, inv:get_size("main") do
		local it = inv:get_stack("main", i)
		if not it:is_empty() and core.get_item_group(it:get_name(), "ammo_bow") ~= 0 then
			arrow_stack = it
			arrow_stack_id = i
			break
		end
	end
	return arrow_stack, arrow_stack_id
end

local function has_arrow(player)
	return core.is_creative_enabled(player:get_player_name()) or (get_arrow(player) and true or false)
end

function mcl_bows.get_arrow_stack_for_bow (player)
	return get_arrow (player)
end

local function player_shoot_arrow (player, power, is_critical)
	local arrow_stack, arrow_stack_id = get_arrow(player)
	local arrow_itemstring
	local has_infinity_enchantment = mcl_enchanting.has_enchantment(player:get_wielded_item(), "infinity")

	if core.is_creative_enabled(player:get_player_name()) then
		if arrow_stack then
			arrow_itemstring = arrow_stack:to_string()
		else
			arrow_itemstring = "mcl_bows:arrow"
		end
	else
		if not arrow_stack then
			return false
		end
		arrow_itemstring = arrow_stack:to_string()
		if not (has_infinity_enchantment and core.get_item_group(arrow_stack:get_name(), "ammo_bow_regular") > 0) then
			arrow_stack:take_item()
		end
		local inv = player:get_inventory()
		inv:set_stack("main", arrow_stack_id, arrow_stack)
	end
	if not arrow_itemstring then
		return false
	end
	local playerpos = mcl_util.target_eye_pos (player)
	playerpos.y = playerpos.y - 0.1
	local dir = player:get_look_dir()
	local yaw = player:get_look_horizontal()

	arrow_itemstring = ItemStack(arrow_itemstring)
	arrow_itemstring:set_count(1)
	arrow_itemstring = arrow_itemstring:to_string()

	mcl_bows.shoot_arrow (arrow_itemstring, playerpos, dir, yaw, player,
			      power, nil, is_critical, player:get_wielded_item (),
			      not has_infinity_enchantment)
	return true
end

local function do_shoot(player, wielditem, usetime_us)
	local enchanted = mcl_enchanting.is_enchanted(wielditem:get_name())
	local charge = math.max(math.min(usetime_us, BOW_CHARGE_TIME_FULL), 0)
	local charge_ratio = charge / BOW_CHARGE_TIME_FULL
	charge_ratio = math.max(math.min(charge_ratio, 1), 0)

	-- Calculate damage and power.
	local is_critical = false
	if charge >= BOW_CHARGE_TIME_FULL then
		is_critical = true
	end

	local has_shot = player_shoot_arrow (player, charge_ratio, is_critical)

	if enchanted then
		wielditem:set_name("mcl_bows:bow_enchanted")
	else
		wielditem:set_name("mcl_bows:bow")
	end

	if has_shot and not core.is_creative_enabled(player:get_player_name()) then
		local durability = BOW_DURABILITY
		local unbreaking = mcl_enchanting.get_enchantment(wielditem, "unbreaking")
		if unbreaking > 0 then
			durability = durability * (unbreaking + 1)
		end
		wielditem:add_wear(65535/durability)
	end
	return wielditem
end

function mcl_bows.player_shoot (player, wielditem, usetime_us)
	player:set_wielded_item(do_shoot(player, wielditem, usetime_us))
end

local bow_levels = {
	["mcl_bows:bow_0"] = 0,
	["mcl_bows:bow_0_enchanted"] = 0,
	["mcl_bows:bow_1"] = 1,
	["mcl_bows:bow_1_enchanted"] = 1,
	["mcl_bows:bow_2"] = 2,
	["mcl_bows:bow_2_enchanted"] = 2,
}

local next_bow = {
	["mcl_bows:bow"] = "mcl_bows:bow_0",
	["mcl_bows:bow_enchanted"] = "mcl_bows:bow_0_enchanted",
	["mcl_bows:bow_0"] = "mcl_bows:bow_1",
	["mcl_bows:bow_0_enchanted"] = "mcl_bows:bow_1_enchanted",
	["mcl_bows:bow_1"] = "mcl_bows:bow_2",
	["mcl_bows:bow_1_enchanted"] = "mcl_bows:bow_2_enchanted",
}

local prolonged_use_duration = math.huge

local function try_use_start(itemstack, player, pointed_thing)
	if not has_arrow(player) then return end

	mcl_player.start_prolonged_use(player, itemstack:get_name())

	playerphysics.add_physics_factor(player, "speed", "mcl_bows:use_bow", PLAYER_USE_BOW_SPEED)
	playerphysics.add_physics_factor(player, "fov", "mcl_bows:bow_zoom", 0.8)

	itemstack:set_name(next_bow[itemstack:get_name()])
	return itemstack
end

local function on_place(itemstack, player, pointed_thing)
	local rc = mcl_util.call_on_rightclick(itemstack, player, pointed_thing)
	if rc then return rc end

	return try_use_start(itemstack, player, pointed_thing)
end

local function on_secondary_use(itemstack, player, pointed_thing)
	local new_wield = try_use_start(itemstack, player, pointed_thing)
	if new_wield then
		player:set_wielded_item(new_wield, true)
	end
end

local function on_prolonged_use_step(player, wielditem, charge_time)
	charge_time = charge_time * 1000000
	local charge_level = bow_levels[wielditem:get_name()]
	if charge_level == 0 and charge_time >= BOW_CHARGE_TIME_HALF
	or charge_level == 1 and charge_time >= BOW_CHARGE_TIME_FULL
	then
		wielditem:set_name(next_bow[wielditem:get_name()])
		return wielditem
	end
end

local function on_prolonged_use_interrupt(player, item, charge_time)
	playerphysics.remove_physics_factor(player, "speed", "mcl_bows:use_bow")
	playerphysics.remove_physics_factor(player, "fov", "mcl_bows:bow_zoom")
	local itemname = item:get_name()
	if itemname:sub(-#"_enchanted") == "_enchanted" then
		item:set_name("mcl_bows:bow_enchanted")
	else
		item:set_name("mcl_bows:bow")
	end
	return item
end

local function on_prolonged_use_release(player, item, charge_time)
	playerphysics.remove_physics_factor(player, "speed", "mcl_bows:use_bow")
	playerphysics.remove_physics_factor(player, "fov", "mcl_bows:bow_zoom")
	return do_shoot(player, item, charge_time * 1000000)
end


-- Bow item, uncharged state
core.register_tool("mcl_bows:bow", {
	description = S("Bow"),
	_tt_help = S("Launches arrows"),
	_doc_items_longdesc = S("Bows are ranged weapons to shoot arrows at your foes.").."\n"..
S("The speed and damage of the arrow increases the longer you charge. The regular damage of the arrow is between 1 and 9. At full charge, there's also a 20% of a critical hit, dealing 10 damage instead."),
	_doc_items_usagehelp = S("To use the bow, you first need to have at least one arrow anywhere in your inventory (unless in Creative Mode). Hold down the right mouse button (or the zoom key) to charge, release to shoot."),
	_doc_items_durability = BOW_DURABILITY,
	inventory_image = "mcl_bows_bow.png",
	wield_scale = mcl_vars.tool_wield_scale,
	stack_max = 1,
	range = 4,
	-- Trick to disable digging as well
	on_use = function() end,
	on_place = on_place,
	on_secondary_use = on_secondary_use,
	_mcl_prolonged_use_duration = prolonged_use_duration,
	_mcl_on_prolonged_use_step = on_prolonged_use_step,
	_mcl_on_prolonged_use_release = on_prolonged_use_release,
	_mcl_on_prolonged_use_interrupt = on_prolonged_use_interrupt,
	touch_interaction = "short_dig_long_place",
	groups = {weapon = 2, weapon_ranged = 1, bow = 1, enchantability = 1, offhand_item = 1},
	_mcl_uses = 385,
	_mcl_burntime = 15
})

-- Bow in charging state
for level=0, 2 do
	core.register_tool("mcl_bows:bow_"..level, {
		description = S("Bow"),
		_doc_items_create_entry = false,
		inventory_image = "mcl_bows_bow_"..level..".png",
		wield_scale = mcl_vars.tool_wield_scale,
		stack_max = 1,
		range = 0, -- Pointing range to 0 to prevent punching with bow :D
		groups = {not_in_creative_inventory=1, not_in_craft_guide=1, bow=1, enchantability=1},
		-- Trick to disable digging as well
		on_use = function() end,
		-- Prevent accidental interaction with itemframes and other nodes
		on_place = function(itemstack)
			return itemstack
		end,
		touch_interaction = "short_dig_long_place",
		_mcl_uses = 385,
	})
end


core.register_craft({
	output = "mcl_bows:bow",
	recipe = {
		{"", "mcl_core:stick", "mcl_mobitems:string"},
		{"mcl_core:stick", "", "mcl_mobitems:string"},
		{"", "mcl_core:stick", "mcl_mobitems:string"},
	}
})

core.register_craft({
	output = "mcl_bows:bow",
	recipe = {
		{"mcl_mobitems:string", "mcl_core:stick", ""},
		{"mcl_mobitems:string", "", "mcl_core:stick"},
		{"mcl_mobitems:string", "mcl_core:stick", ""},
	}
})

doc.add_entry_alias("tools", "mcl_bows:bow", "tools", "mcl_bows:bow_0")
doc.add_entry_alias("tools", "mcl_bows:bow", "tools", "mcl_bows:bow_1")
doc.add_entry_alias("tools", "mcl_bows:bow", "tools", "mcl_bows:bow_2")
