-- Register some trackables

core.register_on_player_inventory_action(
	function(player, action, inventory, inventory_info)
		-- TODO: Maybe need move for crafting in 2x2
		if action == "put" then
			mcl_advancements.notify_trackable("mcl:obtain_item", player, inventory_info.stack)
		end
	end
)

mcl_damage.register_on_death(function(obj, reason)
	if reason.source and reason.source:is_player() then
		mcl_advancements.notify_trackable("mcl:kill_entity", reason.source, {entity = obj:get_luaentity(), reason = reason})
	end

	if obj and obj:is_player() then
		mcl_advancements.notify_trackable("mcl:player_is_killed", obj, {reason = reason})
	end
end)

mcl_damage.register_on_damage(function(obj, damage, reason)
	core.debug("Damage to: " .. mcl_util.get_object_name(obj))
	if reason.source and reason.source:is_player() then
		mcl_advancements.notify_trackable("mcl:hurt_entity", reason.source, {entity = obj:get_luaentity(), damage = damage, reason = reason})
	end

	if obj and obj:is_player() then
		core.debug("Damage to player")
		mcl_advancements.notify_trackable("mcl:player_is_hurt", obj, {damage = damage, reason = reason})
	end
end)

mcl_worlds.register_on_dimension_change(function (player, dimension, prev_dimension)
	mcl_advancements.notify_trackable("mcl:change_dimension", player, {to = dimension, from = prev_dimension})
end)

core.register_on_item_eat(function(hunger_points, replace_with_item, itemstack, user, pointed_thing)
	mcl_advancements.notify_trackable("mcl:eat_item", user, itemstack)
end)

core.register_globalstep(function(dtime)
	for _, player in ipairs(core.get_connected_players()) do
		mcl_advancements.notify_trackable("mcl:tick", player, nil)

		-- TODO: It is too performance-problematic that this is triggered so often?
		mcl_advancements.notify_trackable("mcl:location", player, player:get_pos())
	end
end)

-- TODO: The mcl:summon_entity trigger should work in a radius of summoned entity,
-- currently only does this for ender dragon
-- TODO: (requires feature) mcl:summon_entity should work for copper golems
