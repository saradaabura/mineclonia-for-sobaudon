local subscribers_by_trackable = {}
mcl_achievements.subscribers_by_trackabe = subscribers_by_trackable

local encountered_loading_error = false
core.register_on_mods_loaded(function()
	if encountered_loading_error then
		error("Errors encountered while registering achievements, see debug.txt for details")
	end
end)

function verify_achievement_definition(def)
	local error_messages = {}

	-- Check subscribed field
	if def.subscribed == nil then
		table.insert(error_messages, "Definition is lacking a `subscribed` field, which should be a list of trackable names")
	elseif type(def.subscribed) ~= "table" then
		table.insert(error_messages, "Definition's `subscribed` field should be a list of strings, got type " .. type(def.subscribed))
	else
		for _, trackable in ipairs(def.subscribed) do
			if type(trackable) ~= "string" then
				table.insert(error_messages, "Definition's `subscribed` field should only contain strings (trackable names), got element of type " .. type(trackable))
				break
			end
		end
	end

	-- Check initial_state field
	if def.initial_state ~= nil and not pcall(function () table.copy(def.initial_state) end) then
		table.insert(error_messages, "Definition's `initial_state` field should be copyable with `table.copy` if it is non-nil")
	end

	return error_messages
end

function mcl_achievements.register_achievement(name, def)
	-- Check def is of correct format
	local error_messages = verify_achievement_definition(def)
	for _, message in ipairs(error_messages) do
		core.debug("Error in definition of achievement '" .. name .. "': " .. message)
	end
	if #error_messages > 0 then
		-- We don't error immediately so as to allow all bad definitions to be reported at once
		encountered_loading_error = true
		return
	end

	--trackable_spec.advancements[name] = def
	for _, subscribed_trackable in ipairs(def.subscribed) do
		local subscription_table = subscribers_by_trackable[subscribed_trackable] or {}
		table.insert(subscription_table, name)
		subscribers_by_trackable[subscribed_trackable] = subscription_table
		core.debug(subscribed_trackable)
	end

	-- the next line does nothing, but technically adheres to the `awards` specification
	def.trigger = {type = "mcl_omnitrigger"}

	awards.register_award(name, def)
end


local omnitrigger_def = {
	type = "custom",
	progress         = "@1/@2 foos",
	auto_description = { "Do a foo", "Foo @1 times" },

	on_register = function(self, def)
		print(def.name .. " was registered with foo trigger type")
	end,
}
function omnitrigger_def.notify(trackable_name, player, details)
	if trackable_name ~= "mcl:tick" and trackable_name ~= "mcl:location" then
		core.debug("Notify: " .. trackable_name)
	end
	assert(player and player.is_player and player:is_player())
	local player_name = player:get_player_name()
	-- This doesn't seem to be part of documented api, but it is exposed
	local data = awards.player(player_name)
	data["mcl_omnitrigger"] = data["mcl_omnitrigger"] or {}
	local data = data["mcl_omnitrigger"]

	local subscribers = subscribers_by_trackable[trackable_name]
	if subscribers == nil then return end
	for _, advancement_name in ipairs(subscribers) do
		local advancement_def = awards.registered_awards[advancement_name]--mcl_achievements.advancements[advancement_name]
		local current_state = data[advancement_name]
		if current_state == nil and advancement_def.initial_state ~= nil then
			current_state = table.copy(advancement_def.initial_state)
		end

		local is_unlocked, new_state = advancement_def.on_trackable(trackable_name, details, current_state, player)
		data[advancement_name] = new_state
		if is_unlocked then
			awards.unlock(player_name, advancement_name)
		end
	end
end


awards.register_trigger("mcl_omnitrigger", omnitrigger_def)

mcl_achievements.notify_trackable = omnitrigger_def.notify

-- Register some trackables

core.register_on_player_inventory_action(
	function(player, action, inventory, inventory_info)
		-- TODO: Maybe need move for crafting in 2x2
		if action == "put" then
			mcl_achievements.notify_trackable("mcl:obtain_item", player, inventory_info.stack)
		end
	end
)

mcl_damage.register_on_death(function(obj, reason)
	if reason.source and reason.source:is_player() then
		mcl_achievements.notify_trackable("mcl:kill_entity", reason.source, {entity = obj:get_luaentity(), reason = reason})
	end

	if obj and obj:is_player() then
		mcl_achievements.notify_trackable("mcl:player_is_killed", obj, {reason = reason})
	end
end)

mcl_damage.register_on_damage(function(obj, damage, reason)
	core.debug("Damage to: " .. mcl_util.get_object_name(obj))
	if reason.source and reason.source:is_player() then
		mcl_achievements.notify_trackable("mcl:hurt_entity", reason.source, {entity = obj:get_luaentity(), damage = damage, reason = reason})
	end

	if obj and obj:is_player() then
		core.debug("Damage to player")
		mcl_achievements.notify_trackable("mcl:player_is_hurt", obj, {damage = damage, reason = reason})
	end
end)

mcl_worlds.register_on_dimension_change(function (player, dimension, prev_dimension)
	mcl_achievements.notify_trackable("mcl:change_dimension", player, {to = dimension, from = prev_dimension})
end)

core.register_on_item_eat(function(hunger_points, replace_with_item, itemstack, user, pointed_thing)
	mcl_achievements.notify_trackable("mcl:eat_item", user, itemstack)
end)

core.register_globalstep(function(dtime)
	for _, player in ipairs(core.get_connected_players()) do
		mcl_achievements.notify_trackable("mcl:tick", player, nil)

		-- TODO: It is too performance-problematic that this is triggered so often?
		mcl_achievements.notify_trackable("mcl:location", player, player:get_pos())
	end
end)

-- TODO: The mcl:summon_entity trigger should work in a radius of summoned entity,
-- currently only does this for ender dragon
-- TODO: (requires feature) mcl:summon_entity should work for copper golems
