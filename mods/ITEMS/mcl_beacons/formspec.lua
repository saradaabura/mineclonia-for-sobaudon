local S = core.get_translator(core.get_current_modname())
local C = core.colorize
local F = core.formspec_escape

local formspec = {}

local beacons_shared
local primary_effects
local secondary_effects

-- This function is returned from this file
local function share_functions(main_beacons_shared)
	beacons_shared = main_beacons_shared
	beacons_shared.formspec = formspec
	primary_effects = beacons_shared.primary_effects
	secondary_effects = beacons_shared.secondary_effects
end


-- ============================================================================
-- FORMSPEC CONSTRUCTION & RENDERING
-- ============================================================================

local function render_formspec_button(img, name, hovertext, is_active, button_enabled, pos)
	local x, y = unpack(pos)
	local tt = "tooltip["..x..","..y..";1,1;".. hovertext .. "]"
	-- TODO: Different selection ui
	if is_active then
		img = img .. "^[colorize:"..mcl_colors.GREEN..":128"
	end

	local generated_formspec
	if button_enabled then
		generated_formspec = "image_button["..x..","..y..";1,1;"..img..";"..name..";]"
	else
		img = img .. "^[colorize:"..mcl_colors.GRAY..":128"
		generated_formspec =  "image["..x..","..y..";1,1;"..img.."]"
	end
	generated_formspec = generated_formspec .. tt
	return generated_formspec
end

local button_positions = {
	swiftness = {2.5, 1.5},
	haste = {3.5, 1.5},
	resistance = {2.5, 3},
	leaping = {3.5, 3},
	strength = {3.0, 4.5},
	regeneration = {7.5, 3.5},
	upgrade_ii = {8.5, 3.5}
}

local function get_button(button_name, button_effect, is_active, required_level, power_level, additional_hovertext)
	local button_pos = button_positions[button_name]

	local effect_def = mcl_potions.registered_effects[button_effect]
	local icon = effect_def.icon

	-- Allow the user to click if either the effect is selectable,
	-- or it is already active (to disable it)
	local button_enabled = required_level <= power_level or is_active

	local hovertext = effect_def.description
	if additional_hovertext then
		hovertext = hovertext .. additional_hovertext
	end

	local button = render_formspec_button(icon, button_name, hovertext, is_active, button_enabled, button_pos)
	return button
end

local function get_confirm_button(selection, fuelled, original_selection)
	-- Confirm button should be disabled if either the selection hasn't changed, or the beacon isn't fuelled
	local tt = "tooltip[8.4,7;1,1;Done]"
	if not fuelled or (
		selection.effect == original_selection.effect
		and selection.effect_level == original_selection.effect_level
		and selection.secondary_effect == original_selection.secondary_effect)
	then
		return "box[8.4,7;1,1;"..mcl_colors.DARK_GRAY.."]"
		.. "image[8.4,7;1,1;beacon_checkmark.png]" .. tt
	else
		return "image_button[8.4,7;1,1;beacon_checkmark.png;confirm;]" .. tt
	end
end

local function get_beacon_formspec(selection, power_level, fuelled, original_selection)
	local selected_effect = selection.effect
	local selected_effect_level = selection.effect_level
	local selected_secondary_effect = selection.secondary_effect

	local formspec_buttons = {}
	for effect, required_level in pairs(primary_effects) do
		local button = get_button(effect, effect, effect == selected_effect, required_level, power_level)
		table.insert(formspec_buttons, button)
	end

	-- Now generate buttons for secondary powers
	for effect, _ in pairs(secondary_effects) do
		local button = get_button(effect, effect, effect == selected_secondary_effect, 4, power_level)
		table.insert(formspec_buttons, button)
	end

	if selected_effect then
		local button_upgrade = get_button("upgrade_ii", selected_effect, selected_effect_level == 2, 4, power_level, " II")
		table.insert(formspec_buttons, button_upgrade)
	end

	local confirm_button = get_confirm_button(selection, fuelled, original_selection)

	local fs = {
		"formspec_version[4]",
		"size[11.75,14.425]",
		"label[0.375,0.375;" .. F(C(mcl_formspec.label_color, S("Beacon"))) .. "]",
		"label[0.5,1;"..core.formspec_escape(S("Primary Power:")).."]",
		"label[5.5,1;"..core.formspec_escape(S("Secondary Power:")).."]",
		"image[1,1.5;1,1;custom_beacon_symbol_4.png]",
		"image[1,3;1,1;custom_beacon_symbol_3.png]",
		"image[1,4.5;1,1;custom_beacon_symbol_2.png]",
		"image[6,3.5;1,1;custom_beacon_symbol_1.png]",
		"item_image[1,7;1,1;mcl_core:diamond]",
		"item_image[2.2,7;1,1;mcl_core:emerald]",
		"item_image[3.4,7;1,1;mcl_core:iron_ingot]",
		"item_image[4.6,7;1,1;mcl_core:gold_ingot]",
		"item_image[5.8,7;1,1;mcl_nether:netherite_ingot]",
		mcl_formspec.get_itemslot_bg_v4(7.2,7,1,1),
		"list[current_player;beacon_fuel;7.2,7;1,1;]",
		confirm_button,
		"image_button_exit[9.6,7;1,1;beacon_cross.png;cancel;]",
		"tooltip[9.6,7;1,1;Cancel]",


		"label[0.375,8.7;" .. F(C(mcl_formspec.label_color, S("Inventory"))) .. "]",
		mcl_formspec.get_itemslot_bg_v4(0.375, 9.1, 9, 3),
		"list[current_player;main;0.375,9.1;9,3;9]",

		mcl_formspec.get_itemslot_bg_v4(0.375, 13.05, 9, 1),
		"list[current_player;main;0.375,13.05;9,1;]",

		"listring[current_player;beacon_fuel]",
		"listring[current_player;main]",
	}
	local rendered = table.concat(fs) .. table.concat(formspec_buttons)
	return rendered
end

-- ============================================================================
-- FIELD VALIDATION
-- ============================================================================

-- Given a button pressed in the beacon menu and the previous effect selection,
-- calculate the new effect selection
local function get_new_selection_on_buttonpress(selection, power_level, button_pressed)
	local selected_effect = selection.effect
	local selected_effect_level = selection.effect_level
	local selected_secondary_effect = selection.secondary_effect

	-- In any case, if the player pressed a primary effect button,
	-- we should try to switch the primary effect to that at level 1
	-- and keep the secondary effect the same if it exists
	-- UNLESS that primary effect is already selected at level 1, in which case toggle it off
	local primary_required_level = primary_effects[button_pressed]
	if selected_effect == button_pressed and selected_effect_level == 1 then
		-- Toggle effect off
		return {
			effect = nil,
			effect_level = 0,
			secondary_effect = nil
		}
	elseif primary_required_level then
		if primary_required_level <= power_level then
			return {
				effect = button_pressed,
				effect_level = 1,
				secondary_effect = nil
			}
		else return end
	end

	-- If we're here, a primary effect button wasn't pressed
	-- We are either selecting or deselecting a secondary power
	-- It shouldn't require a power level of 4 to deselect an effect that needs that level
	-- We can ignore the case where there isn't currently even a primary as you shouldn't be able to select a secondary yet
	-- TODO: At the moment, when no primary is selected, the secondary effect (regeneration)
	-- is still a button that can be pressed, but it does nothing.
	-- I think this is the same as MC, but it could be a bit confusing for the user

	if selected_effect_level == 2 then
		-- First effect at level 2, there should currently be no secondary effect

		if secondary_effects[button_pressed] then
			if power_level < 4 then return end
			return {
				effect = selected_effect,
				effect_level = 1,
				secondary_effect = button_pressed
			}
		elseif button_pressed == "upgrade_ii" then
			-- Toggle upgrade off; downgrade to level 1
			return {
				effect = selected_effect,
				effect_level = 1,
				secondary_effect = nil
			}
		else return end
	elseif selected_secondary_effect then
		-- There is a primary and a secondary; the primary should be at level 1

		if secondary_effects[button_pressed] then
			-- Toggle secondary effect off
			return {
				effect = selected_effect,
				effect_level = 1,
				secondary_effect = nil
			}
		elseif button_pressed == "upgrade_ii" then
			if power_level < 4 then return end
			return {
				effect = selected_effect,
				effect_level = 2,
				secondary_effect = nil
			}
		else return end
	elseif selected_effect then
		-- There is only a primary effect on level 1
		if power_level < 4 then return end
		if secondary_effects[button_pressed] then
			return {
				effect = selected_effect,
				effect_level = 1,
				secondary_effect = button_pressed
			}
		elseif button_pressed == "upgrade_ii" then
			return {
				effect = selected_effect,
				effect_level = 2,
				secondary_effect = nil
			}
		else return end
	end
end

-- ============================================================================
-- PLAYER SELECTION TRACKING
-- ============================================================================

-- ## Explanation
-- Before spending the ingot/gem to update the beacon's effect selection (see the BEACON EFFECT section of init.lua),
-- players may change the provisional selection to be applied as much as they want.
-- Since this involves multiple button clicks and updating the formspec,
-- we have to keep track of it here on the server.
--
-- `ongoing_selections` is a table which stores the selections which players have made
-- but not committed to in the beacon formspec
-- Its keys are player names, and values are tables of the form:
-- {
-- 	pos = <the position of the beacon of which the player is editing the effect selection>,
-- 	selection = <the current provisional effect selection>
-- }
-- This is updated every time a player presses a button in the beacon menu

local ongoing_selections = {}
local BEACON_FORMNAME = "mcl_beacons:beacon"

function set_player_selection(playername, beacon_pos, selection)
	local current_data = ongoing_selections[playername]
	ongoing_selections[playername] = {
		pos = beacon_pos,
		selection = selection,
		original_selection = (current_data and current_data.original_selection) or selection
	}
end

function get_player_selection(playername)
	return ongoing_selections[playername]
end

function clear_player_selection(playername)
	ongoing_selections[playername] = nil
end

local function show_beacon_formspec(player, beacon_pos, selection)
	local playername = player:get_player_name()
	set_player_selection(playername, beacon_pos, selection)
	local power_level = beacons_shared.get_stored_power_level(beacon_pos)
	local fuelled = beacons_shared.inventory.is_fuel_in_slot(player)
	local original_selection = get_player_selection(playername).original_selection
	local formspec = get_beacon_formspec(selection, power_level, fuelled, original_selection)
	core.show_formspec(playername, BEACON_FORMNAME, formspec)
end

function formspec.refresh_beacon_formspec(player)
	local playername = player:get_player_name()
	local selection_details = get_player_selection(playername)
	if not selection_details then return end
	show_beacon_formspec(player, selection_details.pos, selection_details.selection)
end

function formspec.open_beacon_formspec(player, beacon_pos)
	local playername = player:get_player_name()

	-- Just in case the selection is somehow left over
	clear_player_selection(playername)

	local selection = beacons_shared.get_stored_selection(beacon_pos)
	show_beacon_formspec(player, beacon_pos, selection)
end

function formspec.update_all_player_formspecs(pos)
	for playername, details in pairs(ongoing_selections) do
		if details.pos == pos then
			local player = core.get_player_by_name(playername)
			if not player then
				clear_player_selection(playername)
				return
			end
			-- TODO: What if a client has somehow closed the formspec without sending quit?
			show_beacon_formspec(player, pos, details.selection)
		end
	end
end

function formspec.close_player_formspecs(pos)
	for playername, details in pairs(ongoing_selections) do
		if details.pos == pos then
			clear_player_selection(playername)
			core.close_formspec(playername, BEACON_FORMNAME)
		end
	end
end

local function on_receive_formspec_fields(player, formname, fields)
	if formname ~= BEACON_FORMNAME then return end
	local playername = player:get_player_name()

	-- TODO: This would break if sometimes we receive two buttonpresses at once; does this happen?
	local got_power_button
	for effect, _ in pairs(primary_effects) do
		if fields[effect] then got_power_button = effect end
	end
	for effect, _ in pairs(secondary_effects) do
		if fields[effect] then got_power_button = effect end
	end
	if fields["upgrade_ii"] then got_power_button = "upgrade_ii" end

	if got_power_button then
		local selection_details = get_player_selection(playername)
		local power_level = beacons_shared.get_stored_power_level(selection_details.pos)
		local new_selection = get_new_selection_on_buttonpress(selection_details.selection, power_level, got_power_button)
		-- If selection was invalid, do nothing
		if not new_selection then return end

		set_player_selection(playername, selection_details.pos, new_selection)
		show_beacon_formspec(player, selection_details.pos, new_selection)
	end

	if fields["confirm"] then
		local selection_details = get_player_selection(playername)
		local selection = selection_details.selection
		local beacon_pos = selection_details.pos
		if core.is_protected (beacon_pos, player) then
			core.record_protection_violation(beacon_pos, player)
			return
		end
		local stack_with_fuel_taken = beacons_shared.inventory.get_stack_with_fuel_taken(player)
		if stack_with_fuel_taken == nil then
			-- There wasn't any beacon fuel, this shouldn't be possible
			return
		end
		local success = beacons_shared.try_update_and_apply_selection(selection, beacon_pos)
		if success then
			beacons_shared.inventory.set_stack(player, stack_with_fuel_taken)
		end
		clear_player_selection(playername)
		core.close_formspec(playername, BEACON_FORMNAME)
		beacons_shared.inventory.refund_stack(player)
	end

	if fields["quit"] then
		clear_player_selection(playername)
		beacons_shared.inventory.refund_stack(player)
	end
end

core.register_on_player_receive_fields(on_receive_formspec_fields)

-- Return the function from the top of the file which will initialise local variables
return share_functions
