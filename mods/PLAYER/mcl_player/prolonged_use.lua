local function is_still_using(player)
	local pinfo = mcl_player.players[player]
	return player:get_wield_index() == pinfo.prolonged_use_index
end

local function clear_prolonged_use_info(player)
	local pinfo = mcl_player.players[player]
	pinfo.prolonged_use_item = nil
	pinfo.prolonged_use_index = nil
	pinfo.prolonged_use_time = nil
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

function mcl_player.get_prolonged_using(player)
	local pinfo = mcl_player.players[player]
	return pinfo and pinfo.prolonged_use_item
end

function mcl_player.start_prolonged_use(player, itemname)
	local pinfo = mcl_player.players[player]
	pinfo.prolonged_use_item = itemname
	pinfo.prolonged_use_time = 0
	pinfo.prolonged_use_index = player:get_wield_index()
end

local function finish_prolonged_use(player)
	assert(mcl_player.get_prolonged_using(player))
	local pinfo = mcl_player.players[player]
	local def = core.registered_items[pinfo.prolonged_use_item]
	local finish_cb = def._mcl_on_prolonged_use_finish
	local current_item_state = get_actual_item(player)
	if finish_cb then
		local new_item = finish_cb(player, current_item_state, pinfo.prolonged_use_time)
		if new_item then
			set_actual_item(player, new_item)
		end
	end
	clear_prolonged_use_info(player)
end

local function release_prolonged_use(player)
	local pinfo = mcl_player.players[player]
	local def = core.registered_items[pinfo.prolonged_use_item]
	local release_cb = def._mcl_on_prolonged_use_release
	local current_item_state = get_actual_item(player)
	if release_cb then
		local new_item = release_cb(player, current_item_state, pinfo.prolonged_use_time)
		if new_item then
			set_actual_item(player, new_item)
		end
	end
	clear_prolonged_use_info(player)
end

local function update_prolonged_use(player, dtime)
	local pinfo = mcl_player.players[player]

	pinfo.prolonged_use_time = pinfo.prolonged_use_time + dtime
	local time_using = pinfo.prolonged_use_time

	local prolonged_use_item = pinfo.prolonged_use_item
	assert(prolonged_use_item)
	if not is_still_using(player) then
		mcl_player.interrupt_prolonged_use(player)
		return
	end
	local def = core.registered_items[prolonged_use_item]
	local prolonged_step_cb = def._mcl_on_prolonged_use_step
	if prolonged_step_cb then
		local current_item_state = get_actual_item(player)
		local new_item = prolonged_step_cb(player, current_item_state, time_using, dtime)
		if new_item then
			set_actual_item(player, new_item)
		end
	end
	if time_using > def._mcl_prolonged_use_duration then
		finish_prolonged_use(player)
	end
end

local function call_interrupt_callback(player)
	assert(mcl_player.get_prolonged_using(player))
	local pinfo = mcl_player.players[player]
	local def = core.registered_items[pinfo.prolonged_use_item]
	local interrupt_cb = def._mcl_on_prolonged_use_interrupt
	if interrupt_cb then
		local current_item_state = get_actual_item(player)
		return interrupt_cb(player, current_item_state, pinfo.prolonged_use_time)
	end
end

function mcl_player.interrupt_prolonged_use(player)
	if not mcl_player.get_prolonged_using(player) then return end
	local new_item = call_interrupt_callback(player)
	if new_item then
		set_actual_item(player, new_item)
	end
	clear_prolonged_use_info(player)
end

mcl_player.register_globalstep(function(player, dtime)
	if mcl_player.get_prolonged_using(player) then
		local control = player:get_player_control()
		if not (control.place or control.zoom) then
			release_prolonged_use(player)
			return
		end
		update_prolonged_use(player, dtime)
	else
		-- The zoom key can also trigger secondary_use for items defining prolonged use
		local control = player:get_player_control()
		local wielditem = player:get_wielded_item()
		local def = wielditem:get_definition()
		if control.zoom and def._mcl_prolonged_use_duration then
			def.on_secondary_use(wielditem, player, mcl_util.get_pointed_thing(player))
		end
	end
end)

core.register_on_leaveplayer(mcl_player.interrupt_prolonged_use)
core.register_on_dieplayer(mcl_player.interrupt_prolonged_use)
core.register_on_shutdown(function()
	for _, player in ipairs(core.get_connected_players()) do
		mcl_player.interrupt_prolonged_use(player)
	end
end)

-- Since the wield index but not the itemstack therein is checked in is_still_using,
-- we can't allow players to move items in or out of that slot during a prolonged use.
-- Let's just cancel all inventory actions by a player during prolonged use, with the
-- exception of dropping an item, as that's the only one that doesn't require a cheat client
core.register_allow_player_inventory_action(function(player, action, inventory, inventory_info)
	if not mcl_player.get_prolonged_using(player) then return end
	local pinfo = mcl_player.players[player]
	if action == "take"
	and inventory_info.listname == "main"
	and inventory_info.index == pinfo.prolonged_use_index then
		-- This is triggered either when the item is dropped while in use
		-- or moved to another inv while in use (only with cheat client)
		-- Manually drop the item and tell engine to disallow the action
		local drop_item = call_interrupt_callback(player) or inventory_info.itemstack
		set_actual_item(player, ItemStack())
		clear_prolonged_use_info(player)

		local take_count = drop_item:get_count()
		-- On servers < 5.16.0, on_drop will also be called with an empty itemstack by the engine
		-- (shouldn't be an issue)
		local leftover = drop_item:get_definition().on_drop(drop_item, player, player:get_pos())
		local actually_dropped_count = leftover and math.max(0, take_count - leftover:get_count()) or take_count
		if actually_dropped_count > 0 then
			local invstack = inventory:get_stack("main", inventory_info.index)
			invstack:take_item(actually_dropped_count)
			inventory:set_stack("main", inventory_info.index, invstack)
		end
		-- TODO: Doesn't call on_player_inventory callbacks
		assert(leftover:is_empty())
	end
	return 0
end)
