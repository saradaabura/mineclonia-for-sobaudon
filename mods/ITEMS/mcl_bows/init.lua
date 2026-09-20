mcl_bows = {}

local modpath = core.get_modpath(core.get_current_modname())

mcl_bows.ammo_group_bow = "ammo_bow"
mcl_bows.ammo_group_bow_regular = "ammo_bow_regular"
mcl_bows.ammo_group_crossbow = "ammo_crossbow"

function mcl_bows.get_ammo(player, ammo_group)
	local inv = player:get_inventory()
	local arrow_stack, arrow_stack_id
	for i=1, inv:get_size("main") do
		local it = inv:get_stack("main", i)
		if not it:is_empty() and core.get_item_group(it:get_name(), ammo_group) ~= 0 then
			arrow_stack = it
			arrow_stack_id = i
			break
		end
	end
	return arrow_stack, arrow_stack_id
end

function mcl_bows.has_ammo(player, ammo_group)
	return core.is_creative_enabled(player:get_player_name()) or (mcl_bows.get_ammo(player, ammo_group) and true or false)
end

--Bow
dofile(modpath .. "/arrow.lua")
dofile(modpath .. "/bow.lua")

--Crossbow
dofile(modpath .. "/crossbow.lua")

--Compatiblility with older Mineclonia worlds
core.register_alias("mcl_throwing:bow", "mcl_bows:bow")
core.register_alias("mcl_throwing:arrow", "mcl_bows:arrow")
