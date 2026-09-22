local NIGHT_VISION_RATIO = 0.45
local S = core.get_translator(core.get_current_modname())

mcl_weather.skybox = {
	def = nil,
	-- Time-of-day boundaries (0 = midnight, 0.25 = sunrise, 0.5 = noon, 0.75 = sunset)
	times = {
		sunrise_start = 0.19,
		day_start     = 0.26,
		sunset_start  = 0.73,
		night_start   = 0.81,
	},
}

local skybox_last_key = {}

local function valid_textures(t)
	return type(t) == "table" and #t == 6
end

-- A texture entry is either a flat list of 6 textures, or a table of
-- phase -> list of 6 textures, e.g. {day = {...}, night = {...}}
local function valid_entry(t)
	if valid_textures(t) then return true end
	if type(t) ~= "table" then return false end
	local any = false
	for _, v in pairs(t) do
		if not valid_textures(v) then return false end
		any = true
	end
	return any
end

local function resolve_entry(entry, phase)
	if valid_textures(entry) then return entry end
	if type(entry) ~= "table" then return nil end
	return entry[phase] or entry.sunset or entry.day or entry.night
end

-- def = {
--   day     = {6 textures},        -- 
--   sunset  = {6 textures},        -- 
--   night   = {6 textures},        -- 
--   sunrise = {6 textures},        -- , falls back to sunset
--
--   rain    = {6 textures},        -- ; also used for snowfall
--                                  -- may instead be {day = {...}, night = {...}, ...}
--   thunder = {6 textures},        -- , falls back to rain (same forms)
--
--   water       = {6 textures},    -- , seen while the head is underwater
--                                  -- if omitted, the current state's sky is kept
--   river_water = {6 textures},    -- , falls back to water (same forms)
--
--   fog     = {day=, sunset=, night=, sunrise=, rain=, thunder=, lightning=,
--              water=, river_water=, underwater=},                          -- 
--   times   = {sunrise_start=, day_start=, sunset_start=, night_start=},      -- 
--
--   visibility = {              -- , per-state toggles
--     default    = {clouds = true},          -- every state
--     clear      = {sun = true, moon = true},-- day, sunrise, sunset, night
--     weather    = {clouds = false},         -- rain, thunder
--     underwater = {clouds = false},         -- merged on top while underwater
--     night      = {sun = false, stars = true},
--     thunder    = {clouds = false},
--   },
--
--   -- legacy shorthand, used as the defaults for clear weather:
--   show_sun = true, show_moon = true, show_stars = true,
--   sunrise_glow = false,          -- draws the engine's sunrise glow
--   clouds = true,                 -- default for every state
-- }
--
-- Visibility keys: sun, moon, stars, clouds, sunrise_glow.
-- State names: day, sunrise, sunset, night, rain, thunder.
-- Group names: default (all states), clear, weather.
-- Unless overridden, clear skies show sun/moon/stars and rain/thunder hide them.
-- Underwater is not a state of its own: 'underwater', 'water' and 'river_water'
-- are merged on top of whatever state applies, so anything they leave out keeps
-- the setting it already had above water. Give none of them and going under the
-- surface changes nothing but the fog.
-- 'clouds' may also be a table of cloud parameters (density, color, height,
-- thickness, speed) instead of true; the defaults return when the state changes.
-- Texture order: Y+ (up), Y- (down), X- (west), X+ (east), Z+ (north), Z- (south)
local SKYBOX_STATES = {
	"day", "sunrise", "sunset", "night", "rain", "thunder", "water", "river_water",
}

function mcl_weather.register_skybox(def)
	-- Every state is , but anything that is given has to be usable
	local registered = 0
	for _, state in ipairs(SKYBOX_STATES) do
		if def[state] ~= nil then
			assert(valid_entry(def[state]), "[mcl_weather] register_skybox: '" .. state
				.. "' needs exactly 6 textures, or a table of phases")
			registered = registered + 1
		end
	end
	if registered == 0 then
		core.log("warning", "[mcl_weather] register_skybox: no textures given, "
			.. "the normal sky will be used everywhere")
	end
	if def.times then
		for k, v in pairs(def.times) do
			mcl_weather.skybox.times[k] = v
		end
	end
	mcl_weather.skybox.def = def
	skybox_last_key = {}
	if mcl_weather.skycolor then
		mcl_weather.skycolor.force_update = true
	end
end

-- Go back to Mineclonia's normal colored sky
function mcl_weather.clear_skybox()
	mcl_weather.skybox.def = nil
	skybox_last_key = {}
	if mcl_weather.skycolor then
		mcl_weather.skycolor.force_update = true
	end
end

local function get_skybox_phase(t)
	local times = mcl_weather.skybox.times
	if t < times.sunrise_start or t >= times.night_start then
		return "night"
	elseif t < times.day_start then
		return "sunrise"
	elseif t < times.sunset_start then
		return "day"
	else
		return "sunset"
	end
end

-- Which state inherits from which, for both textures and visibility
local STATE_FALLBACK = {
	thunder     = "rain",
	river_water = "water",
	sunrise     = "sunset",
}

-- Group names usable in 'visibility' alongside individual states
local STATE_GROUP = {
	day = "clear", sunrise = "clear", sunset = "clear", night = "clear",
	rain = "weather", thunder = "weather",
}

local DEFAULT_VISIBILITY = {
	clear   = {sun = true,  moon = true,  stars = true,  clouds = true, sunrise_glow = false},
	weather = {sun = false, moon = false, stars = false, clouds = true, sunrise_glow = false},
}

-- Which set of built-in defaults a state starts from
local function default_visibility_for(state)
	if state == "rain" or state == "thunder" then
		return DEFAULT_VISIBILITY.weather
	end
	return DEFAULT_VISIBILITY.clear
end

-- Works out which of sun/moon/stars/clouds are shown for the current state.
-- Order, later wins: built-in default -> legacy top-level fields ->
-- visibility.default -> visibility.<group> -> visibility.<inherited state>
-- -> visibility.<state>
local function get_visibility(def, state, is_clear)
	local v = {}
	for k, val in pairs(default_visibility_for(state)) do
		v[k] = val
	end

	if is_clear then
		if def.show_sun ~= nil then v.sun = def.show_sun end
		if def.show_moon ~= nil then v.moon = def.show_moon end
		if def.show_stars ~= nil then v.stars = def.show_stars end
		if def.sunrise_glow ~= nil then v.sunrise_glow = def.sunrise_glow end
	end
	if def.clouds ~= nil then
		v.clouds = def.clouds
	end

	local vis = def.visibility
	if vis then
		local layers = {}
		if vis.default then layers[#layers + 1] = vis.default end
		local group = STATE_GROUP[state]
		if group and vis[group] then layers[#layers + 1] = vis[group] end
		local parent = STATE_FALLBACK[state]
		if parent and vis[parent] then layers[#layers + 1] = vis[parent] end
		if vis[state] then layers[#layers + 1] = vis[state] end
		for _, layer in ipairs(layers) do
			for k, val in pairs(layer) do
				v[k] = val
			end
		end
	end
	return v
end

-- Underwater settings are merged over the state that would apply otherwise, so
-- anything left out keeps the value it has above water.
local function overlay_water_visibility(v, def, water_state)
	local vis = def.visibility
	if not vis then return v end
	local layers = {}
	if vis.underwater then layers[#layers + 1] = vis.underwater end
	if vis.water then layers[#layers + 1] = vis.water end
	if water_state == "river_water" and vis.river_water then
		layers[#layers + 1] = vis.river_water
	end
	for _, layer in ipairs(layers) do
		for k, val in pairs(layer) do
			v[k] = val
		end
	end
	return v
end

-- Custom cloud parameters are only resent when they change, and the world
-- defaults are restored as soon as a state without them takes over.
local skybox_custom_clouds = {}

local function default_cloud_parameters()
	return mcl_worlds.get_cloud_parameters()
		or {height = mcl_worlds.layer_to_y(127), speed = {x = -2, z = 0}, thickness = 4, color = "#FFF0FEF"}
end

local function apply_cloud_parameters(player, params)
	local name = player:get_player_name()
	if params then
		local sig = core.serialize(params)
		if skybox_custom_clouds[name] ~= sig then
			player:set_clouds(params)
			skybox_custom_clouds[name] = sig
		end
	elseif skybox_custom_clouds[name] then
		player:set_clouds(default_cloud_parameters())
		skybox_custom_clouds[name] = nil
	end
end

-- Textures for one state, following the inheritance table (thunder -> rain,
-- river_water -> water, sunrise -> sunset). nil if the state has none.
local function textures_for(def, state, phase)
	if not state then return nil end
	local parent = STATE_FALLBACK[state]
	return resolve_entry(def[state] or (parent and def[parent]), phase)
end

-- True if custom textures exist for the situation the player is in right now.
-- Anything without textures falls through to Mineclonia's normal sky.
local function skybox_available(weather, water_state)
	local def = mcl_weather.skybox.def
	if not def then return false end
	local phase = get_skybox_phase(core.get_timeofday())
	if water_state and textures_for(def, water_state, phase) then
		return true
	end
	return textures_for(def, weather or phase, phase) ~= nil
end

-- Called for other dimensions and any sky this module does not draw
local function release_skybox(player)
	apply_cloud_parameters(player, nil)
end

-- state:       nil for clear skies, otherwise "rain" or "thunder"
-- lightning:   true while a lightning flash is on screen
-- water_state: nil, "water" or "river_water" while the head is submerged
-- Returns true if a custom skybox was applied, false if none is registered
-- for this situation (caller should then draw the normal sky).
local function apply_custom_skybox(player, fallback_fog, state, lightning, water_state)
	local def = mcl_weather.skybox.def
	if not def then
		return false
	end

	local phase = get_skybox_phase(core.get_timeofday())
	local is_clear = state == nil
	if is_clear then
		state = phase
	end
	local textures = textures_for(def, state, phase)

	-- Underwater: swap in the water textures if there are any, otherwise keep
	-- the textures chosen above and only merge the underwater settings.
	if water_state then
		textures = textures_for(def, water_state, phase) or textures
	end

	if not textures then
		-- Nothing registered for this state: keep Mineclonia's normal sky
		release_skybox(player)
		return false
	end

	local vis = get_visibility(def, state, is_clear)
	if water_state then
		vis = overlay_water_visibility(vis, def, water_state)
	end
	local clouds_visible = vis.clouds ~= false and vis.clouds ~= nil
	local cloud_params = type(vis.clouds) == "table" and vis.clouds or nil

	local fog
	if def.fog then
		if water_state then
			fog = def.fog[water_state] or def.fog.water or def.fog.underwater
		end
		if not fog and lightning then
			fog = def.fog.lightning
		end
		if not fog and not is_clear and not water_state then
			local parent = STATE_FALLBACK[state]
			fog = def.fog[state] or (parent and def.fog[parent])
		end
		-- Underwater keeps the water color if no fog was given for it;
		-- every other state can fall back to the time-of-day fog.
		if not fog and not water_state then
			fog = def.fog[phase] or def.fog.sunset
		end
	end
	fog = fog or fallback_fog or "#C0D8FF"

	-- Only resend when the state/fog/clouds changed or something else replaced
	-- the sky (water, another dimension), so textures aren't resent every tick.
	local name = player:get_player_name()
	local key = state .. "|" .. tostring(water_state) .. "|" .. phase .. "|"
		.. tostring(fog) .. "|" .. tostring(clouds_visible)
	local current = player:get_sky(true)
	if current.type ~= "skybox" or skybox_last_key[name] ~= key then
		player:set_sky({
			type = "skybox",
			base_color = fog,
			textures = textures,
			clouds = clouds_visible,
		})
		skybox_last_key[name] = key
	end

	local show_sun = vis.sun ~= false
	player:set_sun({visible = show_sun, sunrise_visible = show_sun and vis.sunrise_glow == true})
	player:set_moon({visible = vis.moon ~= false})
	player:set_stars({visible = vis.stars ~= false})
	apply_cloud_parameters(player, cloud_params)
	return true
end

-- Players whose sky is controlled by skybox_api (if that mod is loaded)
local function uses_external_sky(player)
	local api = rawget(_G, "skybox_api")
	return api ~= nil and api.get_active ~= nil and api.get_active(player) ~= nil
end

core.register_on_leaveplayer(function(player)
	local name = player:get_player_name()
	skybox_last_key[name] = nil
	skybox_custom_clouds[name] = nil
end)

-- ============================================================================

function mcl_weather.set_sky_box_clear(player, sky, fog)
	if mcl_serverplayer.is_csm_at_least (player, 2) then
		return
	end

	local pos = player:get_pos()
	if core.get_item_group(core.get_node(vector.new(pos.x,pos.y+1.5,pos.z)).name, "water") ~= 0 then return end
	local sc = {
			day_sky = "#7BA4FF",
			day_horizon = "#C0D8FF",
			dawn_sky = "#7BA4FF",
			dawn_horizon = "#C0D8FF",
			night_sky = "#000000",
			night_horizon = "#4A6790",
			indoors = "#C0D8FF",
			fog_sun_tint = "#ff5f33",
			fog_moon_tint = nil,
			fog_tint_type = "custom"
		}
	if sky then
		sc.day_sky = sky
		sc.dawn_sky = sky
	end
	if fog then
		sc.day_horizon = fog
		sc.dawn_horizon = fog
	end
	player:set_sky({
		type = "regular",
		sky_color = sc,
		clouds = true,
	})
end

function mcl_weather.set_sky_color(player, def)
	if mcl_serverplayer.is_csm_at_least (player, 2) then
		return
	end

	local pos = player:get_pos()
	if core.get_item_group(core.get_node(vector.offset(pos, 0, 1.5, 0)).name, "water") ~= 0 then return end
	player:set_sky({
		type = def.type,
		sky_color = def.sky_color,
		clouds = def.clouds,
	})
end

local function get_sky_color (pos)
	local nodepos = mcl_util.get_nodepos (pos)
	return mcl_biome_dispatch.get_sky_color (nodepos)
end

local function get_fog_color (pos)
	local nodepos = mcl_util.get_nodepos (pos)
	return mcl_biome_dispatch.get_fog_color (nodepos)
end

local function get_both_colors (pos)
	local nodepos = mcl_util.get_nodepos (pos)
	return mcl_biome_dispatch.get_sky_and_fog_colors (nodepos)
end

mcl_weather.skycolor = {
	-- Should be activated before do any effect.
	active = true,

	-- To skip update interval
	force_update = true,

	-- Update interval.
	update_interval = 3,

	-- Main sky colors: starts from midnight to midnight.
	-- Please do not set directly. Use add_layer instead.
	colors = {},

	-- min value which will be used in color gradient, usualy its first user given color in 'pure' color.
	min_val = 0,

	-- number of colors while constructing gradient of user given colors
	max_val = 1000,

	-- Table for tracking layer order
	layer_names = {},

	-- To layer to colors table
	add_layer = function(layer_name, layer_color, _)
		mcl_weather.skycolor.colors[layer_name] = layer_color
		table.insert(mcl_weather.skycolor.layer_names, layer_name)
		mcl_weather.skycolor.force_update = true
	end,

	current_layer_name = function()
		return mcl_weather.skycolor.layer_names[#mcl_weather.skycolor.layer_names]
	end,

	-- Retrieve layer from colors table
	retrieve_layer = function()
		local last_layer = mcl_weather.skycolor.current_layer_name()
		return mcl_weather.skycolor.colors[last_layer]
	end,

	-- Remove layer from colors table
	remove_layer = function(layer_name)
		for k, name in pairs(mcl_weather.skycolor.layer_names) do
			if name == layer_name then
				table.remove(mcl_weather.skycolor.layer_names, k)
				mcl_weather.skycolor.force_update = true
				return
			end
		end
	end,

	-- Wrapper for updating day/night ratio that respects night vision
	override_day_night_ratio = function(player, ratio)
		if not mcl_serverplayer.is_csm_at_least (player, 2) then
			local meta = player:get_meta()
			local has_night_vision = meta:get_int("night_vision") == 1
			local has_darkness = meta:get_int("darkness") == 1
			local is_visited_shepherd = meta:get_int("mcl_shepherd:special") == 1
			local arg
			if has_darkness and not is_visited_shepherd then
				if has_night_vision then arg = 0.1
				else arg = 0 end
			else
				-- Apply night vision only for dark sky
				local is_dark = core.get_timeofday() > 0.8 or core.get_timeofday() < 0.2 or mcl_weather.state ~= "none"
				local pos = player:get_pos()
				local dim = mcl_worlds.pos_to_dimension(pos)
				if (has_night_vision or is_visited_shepherd) and is_dark and dim ~= "nether" and dim ~= "end" then
					if ratio == nil then
						arg = NIGHT_VISION_RATIO
					else
						arg = math.max(ratio, NIGHT_VISION_RATIO)
					end
				else
					arg = ratio
				end
			end
			player:override_day_night_ratio(arg)
		end
	end,

	-- Update sky color. If players not specified update sky for all players.
	update_sky_color = function(players)
		-- Override day/night ratio as well
		players = mcl_weather.skycolor.utils.get_players(players)
		for _, player in ipairs(players) do
			local pos = player:get_pos()
			local dim = mcl_worlds.pos_to_dimension(pos)
			local has_weather = (mcl_worlds.has_weather(pos) and (mcl_weather.state =="rain" or mcl_weather.state == "thunder") and mcl_weather.has_snow(pos)) or ((mcl_weather.state =="rain" or mcl_weather.state == "thunder") and mcl_weather.has_rain(pos))
			local checkname = core.get_node(vector.new(pos.x,pos.y+1.5,pos.z)).name
			local underwater = core.get_item_group(checkname, "water") ~= 0
			local water_fog = nil
			-- Which weather state the custom skybox would use right now
			local weather_state = nil
			if mcl_weather.state ~= "none" then
				weather_state = (mcl_weather.state == "thunder") and "thunder" or "rain"
			end
			-- nil unless the player's head is submerged
			local water_state, water_color = nil, nil
			if underwater then
				local is_river = checkname == "mclx_core:river_water_source"
					or checkname == "mclx_core:river_water_flowing"
				water_color = is_river and "#0084FF" or "#3F76E4"
				water_state = is_river and "river_water" or "water"
				water_fog = water_color
			end

			-- Does the custom skybox cover this player's situation? If it does,
			-- it draws the underwater sky too, so the water sky below is skipped.
			local skybox_handles = dim == "overworld"
				and skybox_available(weather_state, water_state)
			if not skybox_handles then
				release_skybox(player)
			end

			if underwater then
				if not skybox_handles then
					player:set_sky({ type = "regular",
						sky_color = {
							day_sky = water_color,
							day_horizon = water_color,
							dawn_sky = water_color,
							dawn_horizon = water_color,
							night_sky = water_color,
							night_horizon = water_color,
							indoors = water_color,
							fog_sun_tint = water_color,
							fog_moon_tint = water_color,
							fog_tint_type = "custom"
						},
						clouds = false,
					})
				end
			end
			if dim == "overworld" then
				local biomesky, biomefog = get_both_colors (pos)
				-- Underwater the fog stays the water color unless def.fog says otherwise
				local fog_hint = water_fog or biomefog
				if (mcl_weather.state == "none") then
					-- Clear weather: use custom skybox textures if registered
					if not apply_custom_skybox(player, fog_hint, nil, false, water_state) then
						mcl_weather.set_sky_box_clear(player,biomesky,biomefog)
						player:set_sun({visible = true, sunrise_visible = true})
						player:set_moon({visible = true})
						player:set_stars({visible = true})
					end
					mcl_weather.skycolor.override_day_night_ratio(player, nil)
				elseif not has_weather then
					-- Weather is running, but nothing is falling here
					if not apply_custom_skybox(player, fog_hint, weather_state, false, water_state) then
						local day_color = mcl_weather.skycolor.get_sky_layer_color(0.15)
						local dawn_color = mcl_weather.skycolor.get_sky_layer_color(0.27)
						local night_color = mcl_weather.skycolor.get_sky_layer_color(0.1)
						mcl_weather.set_sky_color(player, {
							type = "regular",
							sky_color = {
								day_sky = day_color,
								day_horizon = day_color,
								dawn_sky = dawn_color,
								dawn_horizon = dawn_color,
								night_sky = night_color,
								night_horizon = night_color,
							},
							clouds = true,
						})
						player:set_sun({visible = false, sunrise_visible = false})
						player:set_moon({visible = false})
						player:set_stars({visible = false})
					end
				elseif has_weather then
					-- Weather skies
					local lightning = mcl_weather.skycolor.current_layer_name() == "lightning"
					if not apply_custom_skybox(player, fog_hint, weather_state, lightning, water_state) then
						local day_color = mcl_weather.skycolor.get_sky_layer_color(0.5)
						local dawn_color = mcl_weather.skycolor.get_sky_layer_color(0.75)
						local night_color = mcl_weather.skycolor.get_sky_layer_color(0)
						mcl_weather.set_sky_color(player, {
							type = "regular",
							sky_color = {
								day_sky = day_color,
								day_horizon = day_color,
								dawn_sky = dawn_color,
								dawn_horizon = dawn_color,
								night_sky = night_color,
								night_horizon = night_color,
							},
							clouds = true,
						})
						player:set_sun({visible = false, sunrise_visible = false})
						player:set_moon({visible = false})
						player:set_stars({visible = false})
					end

					local lf = mcl_weather.get_current_light_factor()
					if lightning then
						mcl_weather.skycolor.override_day_night_ratio(player, 1)
					elseif lf then
						-- This used to be blatantly wrong and there appears to be another
						-- fairly complex solution around so I will explain what it's doing (now):
						-- The light is basically derived by the distance of the current time to
						-- 0.5 which means midday/noon. i.e. the key here is 1 - math.abs(0.5 - w)
						-- the rest is just modifications and a minimum light level of 0.2
						local w = core.get_timeofday()
						local light = math.max(0.2,((1 - math.abs(0.5 - w)) * lf) - 0.15)
						mcl_weather.skycolor.override_day_night_ratio(player, light)
					else
						mcl_weather.skycolor.override_day_night_ratio(player, nil)
					end
				end
			elseif dim == "end" then
				local biomesky = get_sky_color (pos) or "#000000"
				local t = "mcl_playerplus_end_sky.png"
				player:set_sky({ type = "skybox",
					base_color = biomesky,
					textures = {t,t,t,t,t,t},
					clouds = false,
				})
				player:set_sun({visible = false , sunrise_visible = false})
				player:set_moon({visible = false})
				player:set_stars({visible = false})
				mcl_weather.skycolor.override_day_night_ratio(player, 0.5)
			elseif dim == "nether" then
				local biomefog = get_fog_color (pos) or "#330808"
				mcl_weather.set_sky_color(player, {
					type = "regular",
					sky_color = {
						day_sky = biomefog,
						day_horizon = biomefog,
						dawn_sky = biomefog,
						dawn_horizon = biomefog,
						night_sky = biomefog,
						night_horizon = biomefog,
						indoors = biomefog,
						fog_sun_tint = biomefog,
						fog_moon_tint = biomefog,
						fog_tint_type = "custom"
					},
					clouds = false,
				})
				player:set_sun({visible = false , sunrise_visible = false})
				player:set_moon({visible = false})
				player:set_stars({visible = false})
				mcl_weather.skycolor.override_day_night_ratio(player, nil)
			elseif dim == "void" then
				player:set_sky({ type = "plain",
					base_color = "#000000",
					clouds = false,
				})
				player:set_sun({visible = false, sunrise_visible = false})
				player:set_moon({visible = false})
				player:set_stars({visible = false})
			end
		end
	end,

	-- Returns current layer color in {r, g, b} format
	get_sky_layer_color = function(timeofday)
		if #mcl_weather.skycolor.layer_names == 0 then
			return nil
		end

		-- min timeofday value 0; max timeofday value 1. So sky color gradient range will be between 0 and 1 * mcl_weather.skycolor.max_val.
		local rounded_time = math.floor(timeofday * mcl_weather.skycolor.max_val)
		local color = mcl_weather.skycolor.utils.convert_to_rgb(mcl_weather.skycolor.min_val, mcl_weather.skycolor.max_val, rounded_time, mcl_weather.skycolor.retrieve_layer())
		return color
	end,

	utils = {
		convert_to_rgb = function(minval, maxval, current_val, colors)
			local max_index = #colors - 1
			local val = (current_val-minval) / (maxval-minval) * max_index + 1.0
			local index1 = math.floor(val)
			local index2 = math.min(math.floor(val)+1, max_index + 1)
			local f = val - index1
			local c1 = colors[index1]
			local c2 = colors[index2]
			return {r=math.floor(c1.r + f*(c2.r - c1.r)), g=math.floor(c1.g + f*(c2.g-c1.g)), b=math.floor(c1.b + f*(c2.b - c1.b))}
		end,

		-- Simply getter. Ether returns user given players list or get all connected players if none provided.
		-- Skips CSM players and players whose sky is controlled by skybox_api.
		get_players = function(players_in)
			local players = {}
			local source = players_in or core.get_connected_players()
			for _, player in ipairs (source) do
				if not mcl_serverplayer.is_csm_at_least (player, 2)
					and not uses_external_sky (player) then
					table.insert (players, player)
				end
			end
			return players
		end,

		-- Returns first player sky color. I assume that all players are in same color layout.
		get_current_bg_color = function()
			local players = mcl_weather.skycolor.utils.get_players(nil)
			if players[1] then
				return players[1]:get_sky(true).sky_color
			end
			return nil
		end
	},

}

local timer = 0
core.register_globalstep(function(dtime)
	if mcl_weather.skycolor.active ~= true or #core.get_connected_players() == 0 then
		return
	end

	if mcl_weather.skycolor.force_update then
		mcl_weather.skycolor.update_sky_color()
		mcl_weather.skycolor.force_update = false
		return
	end

	-- regular updates based on iterval
	timer = timer + dtime;
	if timer >= mcl_weather.skycolor.update_interval then
		mcl_weather.skycolor.update_sky_color()
		timer = 0
	end

end)

local function initsky(player)
	if player.set_lighting then
		player:set_lighting({
			shadows = { intensity = 0.33 },
			volumetric_light = { strength = 0.45 },
			exposure = {
				luminance_min = -3.5,
				luminance_max = -2.5,
				exposure_correction = 0.35,
				speed_dark_bright = 1500,
				speed_bright_dark = 700,
			},
			saturation = 1.1,
		})
	end

	if (mcl_weather.skycolor.active) then
		mcl_weather.skycolor.force_update = true
	end

	player:set_clouds(mcl_worlds.get_cloud_parameters() or {height=mcl_worlds.layer_to_y(127), speed={x=-2, z=0}, thickness=4, color="#FFF0FEF"})
end

core.register_on_joinplayer(initsky)
core.register_on_respawnplayer(initsky)

mcl_worlds.register_on_dimension_change(function(player)
	mcl_weather.skycolor.update_sky_color({player})
end)