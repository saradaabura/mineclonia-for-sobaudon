local S = core.get_translator(core.get_current_modname())

local beacon_beam_height = 300

-- Used to share functions between files of this mod
local beacons_shared = {}

-- ============================================================================
-- BEAM ALGORITHMS
-- ============================================================================

-- These are the 5 types of node that a beacon beam needs to distinguish between
-- (apart from colour)
-- For their definition, see `get_node_type` below
local AIR = 0
local IGNORE = 1
local BEAM = 2
local PASS_THROUGH = 3
local BLOCK = 4

local function get_node_type(nodename)
	if nodename == "air" then return AIR end
	if nodename == "ignore" then return IGNORE end
	if nodename == "mcl_beacons:beacon_beam" then return BEAM end
	if nodename == "mcl_core:bedrock" or nodename == "mcl_core:void" then return PASS_THROUGH end
	local def = core.registered_nodes[nodename]

	-- Undefined nodenames should be treated as BLOCK
	if def and not def.groups.opaque then
		return PASS_THROUGH
	else
		return BLOCK
	end
end

local function get_beam_color(nodename)
	if core.get_item_group(nodename,"material_glass") == 0
	and core.get_item_group(nodename, "glass") == 0
	then return end

	local def = core.registered_nodes[nodename]
	if def and def._color then
		return mcl_dyes.colors[def._color].palette_index
	end
end

local function check_sky_access(pos)
	for offset = 1, beacon_beam_height do
		local node = core.get_node(vector.offset(pos, 0, offset, 0))
		local node_type = get_node_type(node.name)
		if node_type == BLOCK then return false end
	end
	return true
end

local function create_beam(pos, load_ignores)
	-- TODO: Currently we can only have beacon beams the same colour as the stained glass types
	-- but in MC the colour is continuous and RGB values are averaged each time the beam passes through stained glass
	local current_beam_color = 0 -- The beacon beam param2 value corresponding to the current beam colour
	local offset = 1
	while offset <= beacon_beam_height do
		local current_pos = vector.offset(pos, 0, offset, 0)
		local node = core.get_node(current_pos)
		local node_type = get_node_type(node.name)

		if node_type == AIR then
			core.set_node(current_pos, {name = "mcl_beacons:beacon_beam", param2 = current_beam_color})
		elseif node_type == IGNORE and load_ignores then
			-- Load this node and don't increase the height for the next iteration
			core.get_voxel_manip():read_from_map(current_pos, current_pos)
			offset = offset - 1
		elseif node_type == PASS_THROUGH then
			-- Change beam colour if this node is a colour changer
			current_beam_color = get_beam_color(node.name) or current_beam_color
		elseif node_type == BEAM then
			-- If there is a beam but it's the wrong colour, set it to the correct colour
			if node.param2 ~= current_beam_color then
				-- Use swap_node so as not to call the beam's on_destruct which tries to update the whole beam
				-- Would persist any of the beam's node meta to the beacon beam (why would there be any?)
				core.swap_node(current_pos, {name = "mcl_beacons:beacon_beam", param2 = current_beam_color})
			end
		elseif node_type == BLOCK then
			return false
		end

		offset = offset + 1
	end
	return true
end

function remove_beam(pos)
	local offset = 1
	while offset <= beacon_beam_height do
		local current_pos = vector.offset(pos, 0, offset, 0)
		local node = core.get_node(current_pos)
		local node_type = get_node_type(node.name)

		if node_type == IGNORE then
			-- We should really load this as otherwise it might just stay there
			-- Load this node and don't increase the height for the next iteration
			core.get_voxel_manip():read_from_map(current_pos, current_pos)
			offset = offset - 1
		elseif node_type == BEAM then
			-- Use swap_node so as not to call the beam's on_destruct which tries to update the whole beam
			-- Would persist any of the beam's node meta to the air (why would there be any?)
			core.swap_node(current_pos, {name = "air"})
		end -- if node is AIR | PASS_THROUGH | BLOCK, do nothing

		offset = offset + 1
	end
	return true
end


-- ============================================================================
-- SOUNDS
-- ============================================================================

-- This maps hashed positions to the IDs of beacon idle sounds
-- Used to make sure at most one idle sound per beacon is playing at once,
-- and that the idle sound stops immediately when the beacon is deactivated
local beacon_sounds = {}

local function play_beacon_activate(pos)
	-- Stop any active humming sound
	local hash = core.hash_node_position(pos)
	local previous_sound = beacon_sounds[hash]
	if previous_sound then core.sound_stop(previous_sound) end

	-- Play activate sound
	core.sound_play("mcl_beacons_activate", {pos=pos, gain=1.0, max_hear_distance=16})
end

local function play_beacon_deactivate(pos)
	-- Stop any active humming sound
	local hash = core.hash_node_position(pos)
	local previous_sound = beacon_sounds[hash]
	if previous_sound then core.sound_stop(previous_sound) end

	-- Play deactivate sound
	core.sound_play("mcl_beacons_deactivate", {pos=pos, gain=1.0, max_hear_distance=16})
end

-- Play the beacon idle sound and cancel the previous one if it is ongoing
local function play_beacon_idle(pos)
	local hash = core.hash_node_position(pos)
	local previous_sound = beacon_sounds[hash]
	if previous_sound then core.sound_stop(previous_sound) end
	beacon_sounds[hash] = core.sound_play("mcl_beacons_beam_idle", {
		pos = pos,
		gain = 0.1,
		max_hear_distance = 7,
		loop = false,
	})
end

-- ============================================================================
-- BEACON ACTIVATION/DEACTIVATION
-- ============================================================================

local function get_pyramid_size(pos)
	for y_offset = 1,4 do
		local block_y = pos.y - y_offset
		for block_x = (pos.x-y_offset),(pos.x+y_offset) do
			for block_z = (pos.z-y_offset),(pos.z+y_offset) do
				if core.get_item_group(core.get_node(vector.new(block_x, block_y, block_z)).name, "beacon_block") == 0 then
					return y_offset - 1
				end
			end
		end
	end
	return 4
end

-- TODO: Is a utility function for this already defined?
local function get_node_force(pos)
	local node = core.get_node(pos)
	if node.name ~= "ignore" then return node end
	-- If it wasn't loaded, load it
	core.get_voxel_manip():read_from_map(pos, pos)
	return core.get_node(pos)
end

local function on_change_power_level(pos, old_level, new_level)
	-- The beacon's power level has changed - award nearby player the beacon achievements
	if new_level == 0 then return end

	-- This is half the size of the cuboid in which the trackable is triggered on players
	local trigger_trackable_range = vector.new(10, 7, 10)

	local min_pos = vector.subtract(pos, trigger_trackable_range)
	local max_pos = vector.add(pos, trigger_trackable_range)
	for _, player in ipairs(core.get_connected_players()) do
		if vector.in_area(player:get_pos(), min_pos, max_pos) then
			local playername = player:get_player_name()
			awards.unlock(playername, "mcl:beacon")
			if new_level == 4 then
				awards.unlock(playername, "mcl:maxed_beacon")
			end
		end
	end
end

local function get_stored_power_level(beacon_pos)
	local meta = core.get_meta(beacon_pos)
	return meta:get_int("power_level")
end
beacons_shared.get_stored_power_level = get_stored_power_level

local function set_stored_power_level(beacon_pos, power_level)
	local meta = core.get_meta(beacon_pos)
	return meta:set_int("power_level", power_level)
end

local function update_beacon_activeness(pos)
	local node = get_node_force(pos)
	if node.name ~= "mcl_beacons:beacon" then return 0 end
	local meta = core.get_meta(pos)
	local stored_level = meta:get_int("power_level") -- correctly returns 0 (i.e. unpowered) if the key doesn't exist
	local pyramid_size = get_pyramid_size(pos)

	if pyramid_size > 0 then
		if stored_level > 0 then
			-- There is a pyramid, it's not new, and there is already a beam
			-- The beam is probably still fine, so let's fix it if any is broken,
			-- and check if it is blocked, but don't bother loading the map if it's not already loaded
			local has_sky_access = create_beam(pos, false)
			if not has_sky_access then
				-- The beam was recently blocked
				set_stored_power_level(pos, 0)
				on_change_power_level(pos, stored_level, 0)
				remove_beam(pos)
				play_beacon_deactivate(pos)
				return 0
			end

			-- Ok, we still have sky access - we just need to check if the beacon has changed size
			if pyramid_size ~= stored_level then
				set_stored_power_level(pos, pyramid_size)
				on_change_power_level(pos, stored_level, pyramid_size)
			end
			return pyramid_size
		else
			-- There is a valid beacon pyramid, but our stored level is 0
			-- Either there's no sky access, or the beacon was recently placed
			if check_sky_access(pos) then
				-- Activate the beacon - since the beam is new, we should load the map to place it
				local sky_access = create_beam(pos, true)
				if not sky_access then
					-- The unlikely (impossible?) event that sky access has been lost since we checked
					remove_beam(pos)
					return 0
				end

				-- Activate the beacon!
				set_stored_power_level(pos, pyramid_size)
				on_change_power_level(pos, 0, pyramid_size)
				play_beacon_activate(pos)
				return pyramid_size
			else return 0 end
		end
	else
		if stored_level > 0 then
			-- The beacon was active, but it isn't any more
			-- If there is a beacon below us, this might be removing part of its beam, but it will soon replace it
			set_stored_power_level(pos, 0)
			on_change_power_level(pos, stored_level, 0)
			remove_beam(pos)
			play_beacon_deactivate(pos)
		end
		-- If stored_level == 0 then don't do anything related to the beam,
		-- as if there is one it is from a beacon below this one

		return 0
	end
end

function before_remove_beacon(pos)
	remove_beam(pos)
	local power_level = get_stored_power_level(pos)
	if power_level > 0 then
		play_beacon_deactivate(pos)
	end
	beacons_shared.formspec.close_player_formspecs(pos)
end

-- ============================================================================
-- EFFECTS (SELECTION AND CONFERRING TO PLAYERS)
-- ============================================================================

-- ## Explanation of effect selections
-- The effects that a beacon should give players are specified in its effect selection
-- An effect selection is a table with the following keys
-- effect = (string)
-- effect_level = (int)
-- secondary_effect = (string)
-- The effect selection is stored in the beacon's node meta
--
-- Allowed effect selections (where (a, b, c) means {effect=a, effect_level=b, secondary_effect=c}):
-- 	- (nil, 0, nil) - the beacon will not try to give any effects
-- 	- (<one of primary_effects>, 1, nil) - the beacon will try to give `effect` at level 1
-- 		This will only be fulfilled if power_level >= primary_effects[effect]
-- 	- (<one of primary_effects>, 2, nil) - the beacon will try to give `effect` at level 2
-- 		This will only be fulfilled if power_level is 4, otherwise it will try to give `effect` at level 1
-- 	- (<one of primary_effects>, 2, <one of secondary_effects>) - the beacon will try to give
-- 		`effect` at level 1 and `secondary_effect` at level 1.
-- 		This will only be fulfilled if the power_level is 4, otherwise it will try only to give `effect` at level 1
--
-- Setting a beacon's meta manually so that it has a level 2 effect and secondary effect will grant both to players

local primary_effects = {
	swiftness = 1,
	haste = 1,
	resistance = 2,
	leaping = 2,
	strength = 3,
}
beacons_shared.primary_effects = primary_effects

local secondary_effects = {
	regeneration = true
}
beacons_shared.secondary_effects = secondary_effects

local function get_stored_selection(pos)
	local meta = core.get_meta(pos)
	return {
		effect = meta:get("effect"),
		effect_level = meta:get_int("effect_level"),
		secondary_effect = meta:get("secondary_effect")
	}
end
beacons_shared.get_stored_selection = get_stored_selection

local function set_stored_selection(pos, selection)
	local meta = core.get_meta(pos)
	meta:set_string("effect", selection.effect)
	meta:set_int("effect_level", selection.effect_level)
	meta:set_string("secondary_effect", selection.secondary_effect)
end

-- Given the effect selection and beacon power level,
-- get the effect which should actually be given to players.
-- If the power level is too low, the effects are downgraded
-- as described above
-- Returns: table mapping effects to level
local function get_actual_effects(selection, power_level)
	local effect = selection.effect
	local ideal_effect_level = selection.effect_level
	local secondary_effect = selection.secondary_effect

	local actual_effects = {}
	if secondary_effect and power_level == 4 then
		actual_effects[secondary_effect] = 1
	end
	if effect then
		local actual_effect_level
		if ideal_effect_level == 2 and power_level == 4 then
			actual_effect_level = 2
		else
			local required_level = primary_effects[effect]
			if required_level and required_level <= power_level then
				actual_effect_level = 1
			end
		end
		if actual_effect_level then
			actual_effects[effect] = actual_effect_level
		end
	end

	return actual_effects
end

-- Apply effects to all players near beacon node at `pos`
-- If there isn't a beacon node at `pos`, do nothing
local function apply_effects(pos)
	local power_level = get_stored_power_level(pos)
	if power_level == 0 then return end
	local selection = get_stored_selection(pos)

	-- If the beacon is no longer powered at the right level,
	-- we have to downgrade the effects accordingly
	local actual_effects = get_actual_effects(selection, power_level)

	-- If no effects are to be applied, return early
	if not next(actual_effects) then return end

	local effect_distance = (power_level + 1) * 10
	-- The effects are applied in a cuboid which stretches
	-- `effect_distance` from the beacon in x and z directions
	-- and from `effect_distance` below the beacon to `beacon_beam_height` above it
	local min_pos = vector.offset(pos, -effect_distance, -effect_distance, -effect_distance)
	local max_pos = vector.offset(pos, effect_distance, beacon_beam_height, effect_distance)

	local effect_duration = (power_level * 2) + 9

	for _, player in ipairs(core.get_connected_players()) do
		if vector.in_area(player:get_pos(), min_pos, max_pos) then
			for effect, level in pairs(actual_effects) do
				-- FIXME: In MC, beacons cause semitransparent particles to be emitted
				-- mcl_potions currently only allows particles or no particles
				-- For now, we'll use no particles, otherwise the particles could get annoying
				mcl_potions.give_effect_by_level(effect, player, level, effect_duration, true)
			end
		end
	end
end

local function is_valid_selection(selection, power_level)
	local effect = selection.effect
	local effect_level = selection.effect_level
	local secondary_effect = selection.secondary_effect

	if secondary_effect ~= nil then
		return effect_level == 1 and power_level == 4 and secondary_effects[secondary_effect]
	elseif effect_level == 2 then
		return power_level == 4 and primary_effects[effect]
	elseif effect_level == 1 then
		local required_level = primary_effects[effect]
		return required_level and required_level <= power_level
	else
		-- Effect level is 0, effect and secondary_effect should be nil
		return effect == nil and secondary_effect == nil
	end
end

function beacons_shared.try_update_and_apply_selection(selection, pos)
	-- Re-check that beacon is active
	local power_level = update_beacon_activeness(pos)
	if is_valid_selection(selection, power_level) then
		set_stored_selection(pos, selection)
		-- Apply effects immediately instead of waiting for the next ABM tick
		apply_effects(pos)
		return true
	else return false end
end

-- ============================================================================
-- TOP-LEVEL CODE
-- ============================================================================

-- Import the other files of this mod; pass them the beacons_shared table
-- which they will read and add functions to
local modpath = core.get_modpath(core.get_current_modname())
dofile(modpath .. "/inventory.lua")(beacons_shared)
dofile(modpath .. "/formspec.lua")(beacons_shared)

local function update_beacon(pos)
	local power_level = update_beacon_activeness(pos)
	if power_level > 0 then
		apply_effects(pos)
		play_beacon_idle(pos)
	end
end

-- Called after a player places a node in the path of a beacon beam
local function after_beam_destruct(beam_pos)
	-- Try to find an active beacon below the beam and update it
	for offset = -1, -beacon_beam_height, -1 do
		local current_pos = vector.offset(beam_pos, 0, offset, 0)
		local node = get_node_force(current_pos)
		if node.name == "mcl_beacons:beacon" and get_stored_power_level(current_pos) > 0 then
			-- There is an active beacon, update it
			update_beacon(current_pos)
			return
		end
	end

	-- We didn't find a beacon which was the source of this beam
	-- This should only be reachable if the beam was placed manually
	-- Let it be
end

core.register_node("mcl_beacons:beacon", {
	description = S("Beacon"),
	drawtype = "mesh",
	collisionbox = {-0.5, -0.5, -0.5, 0.5, 0.5, 0.5},
	mesh = "mcl_beacon.b3d",
	tiles = {"beacon_UV.png"},
	paramtype = "light",
	is_ground_content = false,
	use_texture_alpha = "clip",
	on_construct = update_beacon,
	on_destruct = before_remove_beacon,
	on_rightclick = function(pos, _, clicker, _, _)
		beacons_shared.formspec.open_beacon_formspec(clicker, pos)
	end,
	light_source = 14,
	groups = {handy=1, deco_block=1},
	drop = "mcl_beacons:beacon",
	sounds = mcl_sounds.node_sound_glass_defaults(),
	_mcl_hardness = 3,
	_configures_formspec = true,
})

core.register_node("mcl_beacons:beacon_beam", {
	tiles = {"blank.png^[noalpha^[colorize:#b8bab9"},
	drawtype = "nodebox",
	node_box = {
		type = "fixed",
		fixed = {
			{-0.1250, -0.5000, -0.1250, 0.1250, 0.5000, 0.1250}
		}
	},
	pointable= false,
	light_source = core.LIGHT_MAX,
	walkable = false,
	groups = {not_in_creative_inventory=1},
	_mcl_hardness = 1200,
	paramtype2 = "color",
	palette = "mcl_dyes_palette.png",
	after_destruct = after_beam_destruct,
	buildable_to = true,
})

core.register_craft({
	output = "mcl_beacons:beacon",
	recipe = {
		{"mcl_core:glass", "mcl_core:glass", "mcl_core:glass"},
		{"mcl_core:glass", "mcl_mobitems:nether_star", "mcl_core:glass"},
		{"mcl_core:obsidian", "mcl_core:obsidian", "mcl_core:obsidian"}
	}
})

core.register_abm{
	label="apply beacon effects to players",
	nodenames = {"mcl_beacons:beacon"},
	interval = 3,
	chance = 1,
	action = update_beacon,
}

-- ============================================================================
-- COMPAT
-- ============================================================================

core.register_lbm({
	label = "Upgrade pre 106.1 and pre 122.1 beacons data",
	name = "mcl_beacons:upgrade_beacon_data",
	nodenames = {"mcl_beacons:beacon"},
	run_at_every_load = false,
	action = function(pos)
		local m = core.get_meta(pos)
		m:set_string("formspec", "")
		-- This deletes anything that was in the beacon
		m:get_inventory():set_size("input", 0)

		if m:get_string ("effect") == "regeneration" then
			m:set_string ("effect", "")
			m:set_string ("secondary_effect", "regeneration")
			m:set_string ("effect_level", 1)
		elseif m:get_string ("effect") == "strenght" then
			m:set_string ("effect", "strength")
		end
	end,
})

local function add_group(item, group)
	local def = core.registered_items[item]
	if def then
		core.override_item(item, {
			groups = table.merge(def.groups or {}, { [group] = 1 })
		})
	end
end

mcl_beacons = {}

function mcl_beacons.register_beaconblock (itemstring)
	mcl_util.log_deprecated_call("error", "[mcl_beacons] use the \"beacon_block\" item group instead!")
	add_group(itemstring, "beacon_block")
end

function mcl_beacons.register_beaconfuel(itemstring)
	mcl_util.log_deprecated_call("error", "[mcl_beacons] use the \"beacon_fuel\" item group instead!")
	add_group(itemstring, "beacon_fuel")
end
