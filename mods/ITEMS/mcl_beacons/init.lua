local S = core.get_translator(core.get_current_modname())

local beacon_beam_height = 300

-- Used to share functions between files of this mod
local beacons_shared = {}

-- The primary and secondary effects given by beacons
-- For more information, see the SELECTING EFFECTS section below
-- If modifying these, be aware that they are also hardcoded in formspec.lua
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

-- ============================================================================
-- BEACON NODE META
-- ============================================================================

local function get_stored_power_level(beacon_pos)
	local meta = core.get_meta(beacon_pos)
	return meta:get_int("power_level")
end
beacons_shared.get_stored_power_level = get_stored_power_level

local function set_stored_power_level(beacon_pos, power_level)
	local meta = core.get_meta(beacon_pos)
	return meta:set_int("power_level", power_level)
end

-- Get the effect selection (see below for explanation)
local function get_stored_selection(pos)
	local meta = core.get_meta(pos)
	return {
		effect = meta:get("effect"),
		effect_level = meta:get_int("effect_level"),
		secondary_effect = meta:get("secondary_effect")
	}
end
beacons_shared.get_stored_selection = get_stored_selection

-- Set the effect selection (see below for explanation)
local function set_stored_selection(pos, selection)
	local meta = core.get_meta(pos)
	meta:set_string("effect", selection.effect or "")
	meta:set_int("effect_level", selection.effect_level or "")
	meta:set_string("secondary_effect", selection.secondary_effect or "")
end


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

local cid_air = core.CONTENT_AIR
local cid_ignore = core.CONTENT_IGNORE
local cid_bedrock = core.get_content_id("mcl_core:bedrock")
local cid_void = core.get_content_id("mcl_core:void")
-- These are set after the nodes are registered below
local cid_beacon_beam
local cid_beacon

local function get_node_type(cid)
	if cid == cid_air then return AIR end
	if cid == cid_ignore then return IGNORE end
	if cid == cid_beacon_beam then return BEAM end
	if cid == cid_bedrock or cid == cid_void then return PASS_THROUGH end
	local nodename = core.get_name_from_content_id(cid)
	local def = core.registered_nodes[nodename]

	-- Undefined nodenames should be treated as BLOCK
	if def and (not def.groups.opaque or def.groups.opaque < 1) then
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
		local color = mcl_dyes.colors[def._color]
		return color and color.palette_index
	end
end

local function check_sky_access(pos)
	-- The sky should be loaded in order to check all of the nodes
	local beam_top = vector.offset(pos, 0, beacon_beam_height, 0)
	core.load_area(pos, beam_top)
	for offset = 1, beacon_beam_height do
		local cid = core.get_node_raw(pos.x, pos.y + offset, pos.z)
		local node_type = get_node_type(cid)
		if node_type == BLOCK then
			return false
		elseif node_type == IGNORE then
			-- We loaded the area but it's still ignore
			-- presumably this means it's not generated yet
			-- Emerge it and update the beacon once it's ready
			core.emerge_area(pos, beam_top, function(_, action, calls_remaining)
				if action == core.EMERGE_ERRORED then
					core.log("warning", "[mcl_beacons] Got error while emerging beacon beam area")
				elseif calls_remaining == 0 then
					beacons_shared.update_beacon_activeness(pos)
				end
			end)
			return false
		end
	end
	return true
end

local band = bit.band
local lshift = bit.lshift
local bor = bit.bor

local function create_beam(pos, load_ignores)
	if load_ignores then
		-- The sky should be loaded in order to check all of the nodes
		local beam_top = vector.offset(pos, 0, beacon_beam_height, 0)
		core.load_area(pos, beam_top)
	end

	-- The beacon beam param2 value corresponding to the current beam colour
	local current_beam_color = nil
	for offset = 1, beacon_beam_height do
		local current_pos = vector.offset(pos, 0, offset, 0)
		local cid, _, param2 = core.get_node_raw(current_pos.x, current_pos.y, current_pos.z)
		local node_type = get_node_type(cid)

		if node_type == AIR then
			-- Use swap_node so as not to trigger liquid updates
			-- Would persist any of the air's node meta to the beacon beam (why would there be any?)
			core.swap_node(current_pos, {name = "mcl_beacons:beacon_beam", param2 = current_beam_color or 0})
		elseif node_type == IGNORE and load_ignores then
			-- Since we loaded the blocks, IGNORE should mean that the block isn't generated
			-- This shouldn't happen since check_sky_access would emerge the beam area if it didn't exist
			-- If we're in some freak deleteblocks race condition, then it should sort itself out soon enough
		elseif node_type == PASS_THROUGH then
			-- Change beam colour if this node is a colour changer
			local node_color = get_beam_color(core.get_name_from_content_id(cid))
			if node_color then
				-- The palette has 256 values; the beacon's param2 should be:
				-- 16 * <dye palette index of second last stained glass> + <dye palette index of last stained glass>
				-- if there have been multiple pieces of stained glass,
				-- 16 * <dye palette index of last stained glass> + <dye palette index of last stained glass>
				-- if there has only been one, or 0 if there have been none
				-- TODO: Currently we can only have beacon beams with colour depending on last two stained glass colours
				-- but in MC the colour is continuous and RGB values are averaged each time the beam passes through stained glass
				current_beam_color = bor(node_color, lshift(band(current_beam_color or node_color, 0xf), 4))
			end
		elseif node_type == BEAM then
			-- If there is a beam but it's the wrong colour, set it to the correct colour
			if param2 ~= current_beam_color then
				-- Use swap_node so as not to call the beam's on_destruct which tries to update the whole beam
				-- Would persist any of the beam's node meta to the beacon beam (why would there be any?)
				core.swap_node(current_pos, {name = "mcl_beacons:beacon_beam", param2 = current_beam_color or 0})

				-- Since the beam colour changed, we should load the rest of it so that we can change the colour of the whole beam
				local beam_top = vector.offset(pos, 0, beacon_beam_height, 0)
				core.load_area(current_pos, beam_top)
			end
		elseif node_type == BLOCK then
			return false
		end
	end
	return true
end

local function remove_beam(pos)
	-- The sky should be loaded in order to check all of the nodes
	local beam_top = vector.offset(pos, 0, beacon_beam_height, 0)
	core.load_area(pos, beam_top)

	for offset = 1, beacon_beam_height do
		local current_pos = vector.offset(pos, 0, offset, 0)
		local cid = core.get_node_raw(current_pos.x, current_pos.y, current_pos.z)
		local node_type = get_node_type(cid)

		if node_type == BEAM then
			-- Use swap_node so as not to call the beam's on_destruct which tries to update the whole beam
			-- Would persist any of the beam's node meta to the air (why would there be any?)
			core.swap_node(current_pos, {name = "air"})
		end
		-- if node is AIR | IGNORE | PASS_THROUGH | BLOCK, do nothing
		-- What is the node_type was IGNORE?
		-- Since we loaded the area, that would mean the map isn't generated there yet,
		-- which should only happen if the blocks have been deleted after the beacon beam was placed.
		-- In that case, we don't need to do anything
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

-- Play the beacon idle sound and cancel the previous one if it is ongoing
-- The sound is about 3s long, so this should be called every 3s (by the ABM).
-- The reason that this isn't longer is that if a sound is played but the player
-- is out of range, they won't be able to hear it even if they get closer.
-- So we have to restart the sound often so that players coming close to
-- the beacon can hear it.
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

local function play_beacon_activate(pos)
	-- Play activate sound
	core.sound_play("mcl_beacons_activate", {pos=pos, gain=1.0, max_hear_distance=16})

	-- Start humming sound
	play_beacon_idle(pos)
end

local function play_beacon_deactivate(pos)
	-- Stop any active humming sound
	local hash = core.hash_node_position(pos)
	local previous_sound = beacon_sounds[hash]
	if previous_sound then
		core.sound_stop(previous_sound)
		beacon_sounds[hash] = nil
	end

	-- Play deactivate sound
	core.sound_play("mcl_beacons_deactivate", {pos=pos, gain=1.0, max_hear_distance=16})
end


-- ============================================================================
-- GIVING EFFECTS TO PLAYERS AND POSITION STORAGE
-- ============================================================================

-- ## How beacons give effects to players
-- Beacons give effects to players up to 300 nodes above them.
-- If we just used an ABM on beacon nodes, this wouldn't work because
-- most of the time ABMs aren't run 300 nodes away from the player.
-- Therefore, we instead maintain a way to find all the beacons a player is
-- near, even if they aren't currently loaded
--
-- Specifically, at runtime, we keep the following:
--
-- `beacon_areastore`: an AreaStore containing regions around active beacons in which
-- players should be given effects.
-- Each region's data is a stringified hash of the beacon position
local beacon_areastore = AreaStore()

-- `areastore_ids`: Table mapping position hashes to ids or regions in the AreaStore
local areastore_ids = {}

-- `power_levels`: Table mapping position hashes to stored power levels
local power_levels = {}

-- The location of active beacons is stored in mod storage
local storage = core.get_mod_storage()

local function get_effect_area_corners(pos, power_level)
	local effect_distance = (power_level + 1) * 10
	-- The effects are applied in a cuboid which stretches
	-- `effect_distance` from the beacon in x and z directions
	-- and from `effect_distance` below the beacon to `beacon_beam_height` above it
	local min_pos = vector.offset(pos, -effect_distance, -effect_distance, -effect_distance)
	local max_pos = vector.offset(pos, effect_distance, beacon_beam_height, effect_distance)
	return min_pos, max_pos
end

local function load_beacon_positions()
	local data = storage:get_string("beacon_data")
	if data == "" then return end
	local data_string = core.decompress(data, "zstd")
	local positions_powers_list = core.parse_json(data_string, nil, true)
	if positions_powers_list == nil then
		core.log("warning", "[mcl_beacons] Saved beacon position data was invalid, beacon positions will not be loaded and existing data will be overwritten")
		return
	end
	for _, position_power in ipairs(positions_powers_list) do
		local pos, power_level = unpack(position_power)
		local hash = core.hash_node_position(pos)
		local min_pos, max_pos = get_effect_area_corners(pos, power_level)
		local area_id = beacon_areastore:insert_area(min_pos, max_pos, string.format("%d", hash))
		areastore_ids[hash] = area_id
		power_levels[hash] = power_level
	end
end
load_beacon_positions()

local function save_beacon_positions()
	local positions_powers_list = {}
	for hash, power_level in pairs(power_levels) do
		local pos = core.get_position_from_hash(hash)
		table.insert(positions_powers_list, {pos, power_level})
	end
	local data_string = core.write_json(positions_powers_list)
	local data = core.compress(data_string, "zstd")
	storage:set_string("beacon_data", data)
end

-- Save the beacon positions on server shutdown
core.register_on_shutdown(save_beacon_positions)

-- We need to write the beacon position data to storage so that it can
-- be recovered, but buffer the writing otherwise this could get slow if
-- there are too many writes.
local MINIMUM_BEACON_SAVE_INTERVAL = 1 -- seconds

-- This variable is nil if the beacon data hasn't been saved in the last
-- MINIMUM_BEACON_SAVE_INTERVAL seconds, otherwise it is the time since
-- the last save
local time_since_save
local function on_stored_positions_change()
	-- Only save if we haven't done so too recently
	if time_since_save == nil then
		save_beacon_positions()
	end
	time_since_save = 0
end

core.register_globalstep(function(dtime)
	if time_since_save then
		time_since_save = time_since_save + dtime
		if time_since_save >= MINIMUM_BEACON_SAVE_INTERVAL then
			time_since_save = nil
		end
	end
end)

-- Updates an active beacon position in the areastore
-- This is called if there is a beacon at `pos` with positive `power_level`
-- If the beacon pos is already stored in the areastore,
-- update it to the new power level.
-- Otherwise, insert it
-- Don't call this if power level is 0 or everything will break
local function update_tracking(pos, power_level)
	local hash = core.hash_node_position(pos)
	local old_area_id = areastore_ids[hash]

	-- If this pos doesn't exist yet, insert it
	if not old_area_id then
		local min_pos, max_pos = get_effect_area_corners(pos, power_level)
		local area_id = beacon_areastore:insert_area(min_pos, max_pos, string.format("%d", hash))
		areastore_ids[hash] = area_id
		power_levels[hash] = power_level
		on_stored_positions_change()
		return
	end

	-- Otherwise, only change anything if the power level has changed
	if power_levels[hash] ~= power_level then
		beacon_areastore:remove_area(old_area_id)
		local min_pos, max_pos = get_effect_area_corners(pos, power_level)
		local area_id = beacon_areastore:insert_area(min_pos, max_pos, string.format("%d", hash))
		areastore_ids[hash] = area_id
		power_levels[hash] = power_level
		on_stored_positions_change()
	end
end

-- Removes a beacon position from the areastore
local function remove_from_tracking(pos)
	local hash = core.hash_node_position(pos)
	local area_id = areastore_ids[hash]
	if not area_id then return end
	power_levels[hash] = nil
	areastore_ids[hash] = nil
	beacon_areastore:remove_area(area_id)
	on_stored_positions_change()
end

-- Given the effect selection and beacon power level,
-- get the effect which should actually be given to players.
-- If the power level is too low, the effects are downgraded
-- as described above
-- Returns: table mapping effects to tables {level = <number>, duration = <number>}
-- For information on what an effect selection is, see the SELECTING EFFECTS section below
local function get_actual_effects(selection, power_level)
	local effect = selection.effect
	local ideal_effect_level = selection.effect_level
	local secondary_effect = selection.secondary_effect

	local duration = (power_level * 2) + 9

	local actual_effects = {}
	if secondary_effect and power_level == 4 then
		actual_effects[secondary_effect] = {
			level = 1,
			duration = duration
		}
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
			actual_effects[effect] = {
				level = actual_effect_level,
				duration = duration
			}
		end
	end

	return actual_effects
end

-- Uses the regions in the beacon areastore to give
-- effects to all players in range of a beacon
local function apply_all_beacon_effects()
	local beacons_with_nearby_players = {}
	local nearby_beacons_by_player = {}
	for player, pos in mcl_player.iterate_connected_players(true) do
		-- Get regions player is in and their associated data
		local effect_regions = beacon_areastore:get_areas_for_pos(pos, false, true)
		local nearby_beacons = {}
		for _, table_data in pairs(effect_regions) do
			local hash = tonumber(table_data.data)
			hash = assert(hash)
			beacons_with_nearby_players[hash] = true
			table.insert(nearby_beacons, hash)
		end
		nearby_beacons_by_player[player] = nearby_beacons
	end

	-- Calculate the effects to apply for beacons with nearby players
	local effects_by_beacon = {}
	for hash, _ in pairs(beacons_with_nearby_players) do
		local beacon_pos = core.get_position_from_hash(hash)
		local power_level = get_stored_power_level(beacon_pos)
		local selection = get_stored_selection(beacon_pos)
		effects_by_beacon[hash] = get_actual_effects(selection, power_level)
	end

	-- For each player, apply effects to them
	for player, nearby_beacons in pairs(nearby_beacons_by_player) do
		-- FIXME: At the moment, mcl_potions doesn't support "effect shadowing"
		-- This is where a player has an effect at a higher level when
		-- an effect at a lower level is applied to them for a longer duration
		-- With effect shadowing, once the higher-level effect expires,
		-- the lower-level effect should be active for the rest of its duration.
		-- At the moment, mcl_potions just cancels the lower-level effect.
		-- The effect shadowing version of the code is commented out below,
		-- followed by the current code

		-- The correct version of the code once effect shadowing exists (untested)
		--[[
		-- Table mapping effect name to table mapping level to duration
		local all_effects = {}

		for _, hash in ipairs(nearby_beacons) do
			local effects = effects_by_beacons[hash]
			for name, details in pairs(effects) do
				local durations_by_level = all_effects[name]
				if not durations_by_level then
					durations_by_level = {}
					all_effects[name] = durations_by_level
				end
				durations_by_level[details.level] = math.max(
					details.duration,
					durations_by_level[details.level] or 0
				)
			end
		end

		-- Give the calculated effects to the player
		for effect, durations_by_level in pairs(all_effects) do
			for level, duration in pairs(durations_by_level) do
				mcl_potions.give_effect_by_level(effect, player, level, duration, true)
			end
		end
		]]

		-- Current non-effect-shadowing code
		-- While inconsistent with MC, this makes the implementation below a
		-- little simpler as we only need to apply each effect at the highest level

		-- Table mapping effect name to table with keys "level" and "duration"
		local all_effects = {}

		for _, hash in ipairs(nearby_beacons) do
			local effects = effects_by_beacon[hash]
			-- Because of the lack of effect shadowing, this is just
			-- an algorithm to apply the details with the max of level (or duration if tied)
			for name, details in pairs(effects) do
				local current_effect_details = all_effects[name]
				if not current_effect_details
					or current_effect_details.level < details.level
					or (current_effect_details.level == details.level
					and current_effect_details.duration < details.duration)
				then
					all_effects[name] = details
				end
			end
		end

		-- Give the effects to the player
		for effect, details in pairs(all_effects) do
			-- FIXME: In MC, beacons cause semitransparent particles to be emitted
			-- mcl_potions currently only allows particles or no particles
			-- For now, we'll use no particles, otherwise the particles could get annoying
			mcl_potions.give_effect_by_level(effect, player, details.level, details.duration, true)
		end
	end
end

-- Give effects to players near a single beacon
-- Used to give effects immediately when the effect selection is changed
local function apply_effects_from_one_beacon(beacon_pos)
	local hash = core.hash_node_position(beacon_pos)
	local area_id = areastore_ids[hash]
	-- Get corners of effect area
	local effect_area = beacon_areastore:get_area(area_id, true)
	local min_pos = effect_area.min
	local max_pos = effect_area.max

	local power_level = get_stored_power_level(beacon_pos)
	local selection = get_stored_selection(beacon_pos)
	local actual_effects = get_actual_effects(selection, power_level)

	for _, player in ipairs(core.get_connected_players()) do
		if vector.in_area(player:get_pos(), min_pos, max_pos) then
			for name, details in pairs(actual_effects) do
				mcl_potions.give_effect_by_level(name, player, details.level, details.duration, true)
			end
		end
	end
end

-- This is the main globalstep that periodically applies effects to players
local APPLY_EFFECT_INTERVAL = 4
local time_since_apply_effect = 0
core.register_globalstep(function(dtime)
	time_since_apply_effect = time_since_apply_effect + dtime
	if time_since_apply_effect >= APPLY_EFFECT_INTERVAL then
		-- No need to catch up on applying effects, set timer to 0
		time_since_apply_effect = 0
		apply_all_beacon_effects()
	end
end)

-- ============================================================================
-- BEACON ACTIVATION/DEACTIVATION
-- ============================================================================

local function get_pyramid_size(pos)
	local pyramid_min = vector.offset(pos, -4, -4, -4)
	local pyramid_max = vector.offset(pos, 4, 0, 4)
	core.load_area(pyramid_min, pyramid_max)
	for y_offset = 1,4 do
		local block_y = pos.y - y_offset
		for block_x = (pos.x-y_offset),(pos.x+y_offset) do
			for block_z = (pos.z-y_offset),(pos.z+y_offset) do
				local nodename = core.get_node(vector.new(block_x, block_y, block_z)).name
				-- If nodename is ignore, this means that the mapblock hasn't yet been generated
				-- So we can assume it doesn't have a beacon pyramid in it
				if core.get_item_group(nodename, "beacon_block") == 0 then
					return y_offset - 1
				end
			end
		end
	end
	return 4
end

local function on_change_power_level(pos, old_level, new_level)
	-- If the power level has changed, we need to update
	-- the formspecs of any players looking at this beacon
	beacons_shared.formspec.update_all_player_formspecs(pos)

	if new_level == 0 then return end
	-- The beacon's power level has changed - award nearby player the beacon achievements

	-- This is half the size of the cuboid in which the trackable is triggered on players
	local trigger_achievement_range = vector.new(10, 7, 10)

	local min_pos = vector.subtract(pos, trigger_achievement_range)
	local max_pos = vector.add(pos, trigger_achievement_range)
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

function beacons_shared.update_beacon_activeness(pos)
	core.load_area(pos)
	local cid = core.get_node_raw(pos.x, pos.y, pos.z)
	if cid ~= cid_beacon then
		-- We are trying to update a beacon that doesn't exist
		-- Let's assume it's been removed by some strange means
		-- We should clear up after it
		remove_from_tracking(pos)
		remove_beam(pos)
		beacons_shared.formspec.close_player_formspecs(pos)
		return 0
	end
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
				remove_from_tracking(pos)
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

			-- Update the beacon position information. If everything is going well, this would only need to be done
			-- if the pyramid_size ~= stored_level, but it is quite cheap to do and this will fix
			-- any issues with saved beacon position data caused by server crashes
			update_tracking(pos, pyramid_size)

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
				update_tracking(pos, pyramid_size)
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
			remove_from_tracking(pos)
			on_change_power_level(pos, stored_level, 0)
			remove_beam(pos)
			play_beacon_deactivate(pos)
		end
		-- If stored_level == 0 then don't do anything related to the beam,
		-- as if there is one it is from a beacon below this one

		return 0
	end
end

local function before_remove_beacon(pos)
	remove_beam(pos)
	remove_from_tracking(pos)
	local power_level = get_stored_power_level(pos)
	if power_level > 0 then
		play_beacon_deactivate(pos)
	end
	beacons_shared.formspec.close_player_formspecs(pos)
end

-- ============================================================================
-- SELECTING EFFECTS
-- ============================================================================

-- This section controls how the effect selection of a beacon can be changed.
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
	local power_level = beacons_shared.update_beacon_activeness(pos)
	if is_valid_selection(selection, power_level) then
		set_stored_selection(pos, selection)
		-- Apply effects from this beacon immediately instead of
		-- waiting for the next time they are globally applied
		apply_effects_from_one_beacon(pos)
		return true
	else return false end
end

-- ============================================================================
-- TOP-LEVEL CODE
-- ============================================================================

-- Import the other files of this mod; pass them the beacons_shared table
-- which they will read and add functions to
local modpath = core.get_modpath(core.get_current_modname())
assert(loadfile(modpath .. "/inventory.lua"))(beacons_shared)
assert(loadfile(modpath .. "/formspec.lua"))(beacons_shared)


-- One of the impacts of keeping a separate record of the beacon positions
-- is that we have to be very careful that it stays correct with the actual positions of beacons

-- The way we will do this is:
-- 	1) For each stored beacon position, if it's in a loaded block,
-- 	check that there is actually an active beacon there (`check_missing_beacons`)
-- 	This prevents stored beacon positions that don't actually exist
-- 	2) For each actual beacon node in the world, if it's in an active block,
-- 	update its activeness (also do this on load)
-- 	This prevents any existing beacons from not being stored,
-- 	and updates the power level of active beacons

-- Part (1) of above
local function check_missing_beacons()
	for hash, _ in pairs(power_levels) do
		local pos = core.get_position_from_hash(hash)
		local cid = core.get_node_raw(pos.x, pos.y, pos.z)
		if cid == cid_beacon or cid == cid_ignore then return end

		-- The node is no longer a beacon
		beacons_shared.update_beacon_activeness(pos)
	end
end

local MISSING_BEACONS_CHECK_INTERVAL = 3
local time_since_missing_beacons_check = 0
core.register_globalstep(function(dtime)
	time_since_missing_beacons_check = time_since_missing_beacons_check + dtime
	if time_since_missing_beacons_check >= MISSING_BEACONS_CHECK_INTERVAL then
		-- No need to "catch up" on missing beacon checks, so set to 0
		time_since_missing_beacons_check = 0
		check_missing_beacons()
	end
end)

-- Part (2) of above
-- The ABM also plays the beacon's idle sound if it's active
core.register_lbm({
	label="Update beacon activeness",
	name="mcl_beacons:update_beacons",
	nodenames = {"mcl_beacons:beacon"},
	run_at_every_load = true,
	action = beacons_shared.update_beacon_activeness,
})

core.register_abm({
	label="Update beacon activeness and play idle beacon sounds",
	nodenames = {"mcl_beacons:beacon"},
	interval = 3,
	chance = 1,
	action = function(pos)
		local power_level = beacons_shared.update_beacon_activeness(pos)
		if power_level > 0 then
			play_beacon_idle(pos)
		end
	end,
})

-- Called after a player places a node in the path of a beacon beam
local function after_beam_destruct(beam_pos)
	-- Try to find an active beacon below the beam and update it
	local search_lowest = vector.offset(beam_pos, 0, -beacon_beam_height, 0)
	core.load_area(search_lowest, beam_pos)
	local got_ignore = false
	for offset = -1, -beacon_beam_height, -1 do
		local current_pos = vector.offset(beam_pos, 0, offset, 0)
		local cid = core.get_node_raw(current_pos.x, current_pos.y, current_pos.z)
		if cid == cid_beacon and get_stored_power_level(current_pos) > 0 then
			-- There is an active beacon, update it
			beacons_shared.update_beacon_activeness(current_pos)
			return
		elseif cid == cid_ignore then
			got_ignore = true
		end
	end

	-- If there was an ignore and no beacon, the mapblock
	-- containing the beacon has been deleted
	-- We should remove any beam nodes, which are between -beacon_beam_height and beacon_beam_height of `beam_pos`
	if got_ignore then
		remove_beam(search_lowest)
		remove_beam(beam_pos)
	end

	-- Otherwise, we just didn't find a beacon which was the source of this beam
	-- This should only be the case if the beam was placed manually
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
	on_construct = beacons_shared.update_beacon_activeness,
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
cid_beacon = core.get_content_id("mcl_beacons:beacon")

core.register_node("mcl_beacons:beacon_beam", {
	drawtype = "mesh",
	mesh = "beam.obj",
	use_texture_alpha = "clip",
	tiles = {{
		name="beacon_beam_animated.png",
		animation = {
			type = "vertical_frames",
			aspect_w = 96,
			aspect_h = 32,
			length = 1
		}
	}},
	pointable= false,
	light_source = core.LIGHT_MAX,
	walkable = false,
	drop = "",
	groups = {not_in_creative_inventory=1, dig_by_water=1, destroy_by_lava=1},
	_mcl_hardness = 1200,
	paramtype2 = "color",
	palette ="beam_palette.png",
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
cid_beacon_beam = core.get_content_id("mcl_beacons:beacon_beam")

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
