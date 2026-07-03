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
-- TODO: Inventory checkers for moving items

local function get_actual_item(player)
	local inv = player:get_inventory()
	local index = mcl_player.players[player].prolonged_use_index
	return inv:get_stack("main", index)
end

local function set_actual_item(player, item)
	local inv = player:get_inventory()
	local index = mcl_player.players[player].prolonged_use_index
	inv:set_stack("main", index, item)
end

function mcl_player.get_prolonged_using(player)
	return mcl_player.players[player].prolonged_use_item
end

function mcl_player.start_prolonged_use(player, itemstack, wield_index)
	local pinfo = mcl_player.players[player]
	pinfo.prolonged_use_item = itemstack:get_name()
	pinfo.prolonged_use_time = 0
	pinfo.prolonged_use_index = wield_index
end

function mcl_player.update_prolonged_use(player, dtime)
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
		mcl_player.finish_prolonged_use(player)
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

function mcl_player.release_prolonged_use(player)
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

function mcl_player.finish_prolonged_use(player)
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

mcl_player.register_globalstep(function(player, dtime)
	if mcl_player.get_prolonged_using(player) then
		local control = player:get_player_control()
		if not (control.place or control.zoom) then
			mcl_player.release_prolonged_use(player)
			return
		end
		mcl_player.update_prolonged_use(player, dtime)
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

-- FIXME: If server crashes/shuts down, interrupt won't be called
core.register_on_leaveplayer(mcl_player.interrupt_prolonged_use)
core.register_on_dieplayer(mcl_player.interrupt_prolonged_use)

local function prolonged_use_drop(itemstack, dropper, pos)
	local new_item = call_interrupt_callback(dropper)
	clear_prolonged_use_info(dropper)
	return core.item_drop(new_item or itemstack, dropper, pos)

end

local function process_definitions()
	for itemname, def in pairs(core.registered_items) do
		local old_on_drop = def.on_drop
		local new_on_drop
		if old_on_drop then
			new_on_drop = function(itemstack, dropper, pos)
				-- old on_drop is not called if a prolonged use was active
				if mcl_player.get_prolonged_using(dropper) then
					return prolonged_use_drop(itemstack, dropper, pos)
				end
				return old_on_drop(itemstack, dropper, pos)
			end
		else
			new_on_drop = function(itemstack, dropper, pos)
				if mcl_player.get_prolonged_using(dropper) then
					return prolonged_use_drop(itemstack, dropper, pos)
				end
			end
		end

		local overrides = {
			on_drop = new_on_drop
		}

		core.override_item(itemname, overrides)
	end
end

core.register_on_mods_loaded(process_definitions)
