local inventory = {}

local beacons_shared

-- This function is returned below
local function share_functions(main_beacons_shared)
	beacons_shared = main_beacons_shared
	beacons_shared.inventory = inventory
end

-- ============================================================================
-- BEACON FORMSPEC INVENTORY
-- ============================================================================

local BEACON_LISTNAME = "beacon_fuel"

local function initialize_player(player)
	local inv = player:get_inventory()
	inv:set_size(BEACON_LISTNAME, 1)
end

core.register_on_joinplayer(initialize_player)

function inventory.is_fuel_in_slot(player)
	local inv = player:get_inventory()
	local fuel = inv:get_stack(BEACON_LISTNAME, 1)

	if fuel:is_empty() then return false end

	local is_beacon_fuel = core.get_item_group(fuel:get_name(), "beacon_fuel") > 0
	return is_beacon_fuel
end


function inventory.get_stack_with_fuel_taken(player)
	local inv = player:get_inventory()
	local fuel = inv:get_stack(BEACON_LISTNAME, 1)

	if fuel:is_empty() then return end

	local is_beacon_fuel = core.get_item_group(fuel:get_name(), "beacon_fuel") > 0
	if not is_beacon_fuel then return end

	fuel:take_item()
	return fuel
end

function inventory.set_stack(player, input)
	local inv = player:get_inventory()
	inv:set_stack(BEACON_LISTNAME, 1, input)
end

local function drop_stack(player, stack)
	local pos = player:get_pos()
	-- Drop item on the ground
	local v = player:get_look_dir()
	local p = vector.offset(pos, 0, 1.2, 0)
	p.x = p.x + (math.random(1, 3) * 0.2)
	p.z = p.z + (math.random(1, 3) * 0.2)
	local obj = core.add_item(p, stack)
	if obj then
		v.x = v.x * 4
		v.y = v.y * 4 + 2
		v.z = v.z * 4
		obj:set_velocity(v)
		obj:get_luaentity()._insta_collect = false
	end
end

-- TODO: Remove code duplication
-- This is copied from mcl_inventory/init.lua
function inventory.refund_stack(player)
	if not player or not player:get_pos() then return end -- make sure player is still there
	local inv = player:get_inventory()

	local itemstack = inv:get_stack(BEACON_LISTNAME, 1)

	-- Return to main inventory
	if inv:room_for_item("main", itemstack) then
		inv:add_item("main", itemstack)
	else
		drop_stack(player, itemstack)
	end
	inv:set_stack(BEACON_LISTNAME, 1, nil)
end


core.register_allow_player_inventory_action(function(player, action, inv, inv_info)
	if action == "move" then
		if inv_info.to_list == BEACON_LISTNAME then
			local stack = inv:get_stack(inv_info.from_list, inv_info.from_index)
			if core.get_item_group(stack:get_name(), "beacon_fuel") > 0 then
				return stack:get_count()
			else
				return 0
			end
		end
	end
end)

core.register_on_player_inventory_action(function(player, action, inv, inv_info)
	if action == "move" then
		if (
			inv_info.to_list == BEACON_LISTNAME
			and inv:get_stack(BEACON_LISTNAME, 1):get_count() == inv_info.count)
		or (
			inv_info.from_list == BEACON_LISTNAME
			and inv:get_stack(BEACON_LISTNAME, 1):get_count() == 0
		) then
			-- Either the fuel slot was empty and is now full,
			-- or was full and is now empty
			beacons_shared.formspec.refresh_beacon_formspec(player)
		end
	end
end)

core.register_on_leaveplayer(inventory.refund_stack)
core.register_on_joinplayer(inventory.refund_stack)

-- Return the function from the top of the file which will initialise local variables
return share_functions
