local finish_reason = {
	SUCCESS = 0,
	RELEASE = 1,
	INTERRUPT = 2
}
mcl_player.prolonged_finish_reason = finish_reason

local function is_still_using(player)
	local pinfo = mcl_player.players[player]
	return player:get_wield_index() == pinfo.prolonged_use_index
end

local function clear_prolonged_use_info(player)
	local pinfo = mcl_player.players[player]
	pinfo.prolonged_use_item = nil
	pinfo.prolonged_use_index = nil
	pinfo.prolonged_use_time = nil
	pinfo.prolonged_use_context = nil
end

local function get_actual_item(player)
	local inv = player:get_inventory()
	local index = mcl_player.players[player].prolonged_use_index
	return inv:get_stack("main", index)
end

local function set_actual_item(player, item)
	local inv = player:get_inventory()
	local index = mcl_player.players[player].prolonged_use_index
	-- If we can, don't play the change animation
	if player:get_wield_index() == index then
		player:set_wielded_item(item, true)
	else
		inv:set_stack("main", index, item)
	end
end

function mcl_player.is_prolonged_using(player)
	return mcl_player.players[player].prolonged_use_index ~= nil
end

function mcl_player.start_prolonged_use(player, itemname, context)
	local pinfo = mcl_player.players[player]
	pinfo.prolonged_use_item = itemname
	pinfo.prolonged_use_time = 0
	pinfo.prolonged_use_index = player:get_wield_index()
	pinfo.prolonged_use_context = context
end

function mcl_player.finish_prolonged_use(player, reason)
	if not mcl_player.is_prolonged_using(player) then
		core.log("warning", "mcl_player.finish_prolonged_use called outside a prolonged use")
		return
	end
	local pinfo = mcl_player.players[player]
	local def = core.registered_items[pinfo.prolonged_use_item]
	local current_item_state = get_actual_item(player)
	local new_item = def._mcl_on_prolonged_use_finish(player, current_item_state, reason, pinfo.prolonged_use_time, pinfo.prolonged_use_context)
	if new_item then
		set_actual_item(player, new_item)
	end
	clear_prolonged_use_info(player)
end

local function update_prolonged_use(player, dtime)
	local pinfo = mcl_player.players[player]

	pinfo.prolonged_use_time = pinfo.prolonged_use_time + dtime
	local time_using = pinfo.prolonged_use_time

	local prolonged_use_item = pinfo.prolonged_use_item
	if not is_still_using(player) then
		mcl_player.finish_prolonged_use(player, finish_reason.INTERRUPT)
		return
	end
	local def = core.registered_items[prolonged_use_item]
	local prolonged_step_func = def._mcl_on_prolonged_use_step
	if prolonged_step_func then
		local current_item_state = get_actual_item(player)
		local new_item, new_context = prolonged_step_func(player, current_item_state, time_using, dtime, pinfo.prolonged_use_context)
		-- The step callback may have called finish, we should check that the prolonged use is ongoing
		if pinfo.prolonged_use_time == nil then return end
		pinfo.prolonged_use_context = new_context
		if new_item then
			set_actual_item(player, new_item)
		end
	end
end

mcl_player.register_globalstep(function(player, dtime)
	if mcl_player.is_prolonged_using(player) then
		local control = player:get_player_control()
		if not (control.place or control.zoom) then
			mcl_player.finish_prolonged_use(player, finish_reason.RELEASE)
			return
		end
		update_prolonged_use(player, dtime)
	else
		-- The zoom key can also trigger secondary_use for items defining prolonged use
		local control = player:get_player_control()
		local wielditem = player:get_wielded_item()
		local def = wielditem:get_definition()
		if control.zoom and def._mcl_on_prolonged_use_step then
			def.on_secondary_use(wielditem, player, mcl_util.get_pointed_thing(player))
		end
	end
end)

-- leaveplayer handled in mcl_player/init.lua
core.register_on_dieplayer(function(player) mcl_player.finish_prolonged_use(player, finish_reason.INTERRUPT) end)
core.register_on_shutdown(function()
	for _, player in ipairs(core.get_connected_players()) do
		mcl_player.finish_prolonged_use(player, finish_reason.INTERRUPT)
	end
end)

-- Since the wield index but not the itemstack therein is checked in is_still_using,
-- we can't allow players to move items in or out of that slot during a prolonged use.
-- Let's just cancel all inventory actions by a player during prolonged use, with the
-- exception of dropping an item, as that's the only one that doesn't require a cheat client
core.register_allow_player_inventory_action(function(player, action, inventory, inventory_info)
	if not mcl_player.is_prolonged_using(player) then return end
	local pinfo = mcl_player.players[player]
	if action == "take"
	and inventory_info.listname == "main"
	and inventory_info.index == pinfo.prolonged_use_index then
		-- This is triggered either when the item is dropped while in use
		-- or moved to another inv while in use (only with cheat client)
		-- Manually drop the item and tell engine to disallow the action
		--
		-- Note that inventory_info.stack isn't necessarily the same as the held
		-- itemstack; it might have a lower count if the player only drops
		-- one of an item.
		-- How many items the player tried to drop
		local requested_drop_count = inventory_info.stack:get_count()
		local pinfo = mcl_player.players[player]
		local def = core.registered_items[pinfo.prolonged_use_item]
		local current_item_state = get_actual_item(player)
		local stack_after_finish = def._mcl_on_prolonged_use_finish(player, current_item_state, finish_reason.INTERRUPT, pinfo.prolonged_use_time, pinfo.prolonged_use_context)
			or current_item_state
		-- How many items we will try to drop give the player's request.
		-- This could be fewer if the finish callback decreased itemstack size
		local attempt_drop_count = math.min(requested_drop_count, stack_after_finish:get_count())

		-- On servers < 5.16.0, on_drop will also be called with an empty itemstack by the engine
		-- (shouldn't be an issue)
		local leftover = stack_after_finish:get_definition().on_drop(stack_after_finish, player, player:get_pos())
		-- How many items the on_drop definition callback actually allowed us to drop
		local actually_dropped_count = leftover
			and math.max(0, attempt_drop_count - leftover:get_count())
			or attempt_drop_count

		stack_after_finish:take_item(actually_dropped_count)
		set_actual_item(player, stack_after_finish)
		clear_prolonged_use_info(player)
	end
	return 0
end)
