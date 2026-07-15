--
-- Sounds
--

mcl_sounds = {}

function mcl_sounds.node_sound_defaults(table)
	table = table or {}
	table.dug = table.dug or              -- Luanti equivalent to Minecraft's "Block broken" sound.
		{name="mcl_sounds_unknown_dug",      gain=1.0, pitch=0.8}
	table.place = table.place or          -- Luanti equivalent to Minecraft's "Block placed" sound.
		{name="mcl_sounds_unknown_place",    gain=1.0, pitch=0.8}
	table.dig = table.dig or              -- Luanti equivalent to Minecraft's "Block breaking" sound.
		{name="mcl_sounds_unknown_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or            -- Luanti equivalent to Minecraft's "Something falls on a block" sound. (NOT YET IMPLEMENTED)
-- 		{name="mcl_sounds_unknown_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or    -- Luanti equivalent to Minecraft's "Footsteps" sound.
		{name="mcl_sounds_unknown_footstep", gain=0.15, pitch=1.0}
	return table
end

function mcl_sounds.node_sound_stone_defaults(table)
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_stone_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_stone_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_stone_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_stone_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_stone_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_metal_defaults(table)
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_metal_dug",      gain=1.0,  pitch=1.2}
	table.place = table.place or
		{name="mcl_sounds_metal_place",    gain=1.0,  pitch=1.2}
	table.dig = table.dig or
		{name="mcl_sounds_metal_dig",      gain=0.25, pitch=0.75}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_metal_slam",     gain=0.5,  pitch=1.25}
	table.footstep = table.footstep or
		{name="mcl_sounds_metal_footstep", gain=0.15, pitch=1.5}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_gravel_defaults(table)
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_gravel_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_gravel_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_gravel_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_gravel_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_gravel_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_sand_defaults(table)
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_sand_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_sand_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_sand_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_sand_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_sand_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_snow_defaults(table)
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_snow_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_snow_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_snow_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_snow_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_snow_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_glass_defaults(table)
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_glass_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_glass_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_glass_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_glass_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_glass_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_wood_defaults(table)
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_wood_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_wood_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_wood_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_wood_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_wood_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_wool_defaults(table)
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_wool_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_wool_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_wool_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_wool_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_wool_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_grass_defaults(table)
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_grass_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_grass_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_grass_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_grass_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_grass_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_water_defaults(table) -- NOTE: These sounds should get reimplemented in another way, but this will do for now.
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_water_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_water_place",    gain=1.0,  pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_water_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_water_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_water_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_lava_defaults(table) -- NOTE: These sounds should get reimplemented in another way, but this will do for now.
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_lava_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_lava_place",    gain=1.0,  pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_lava_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_lava_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_lava_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

-- Player death sound
core.register_on_dieplayer(function(player)
	-- TODO: Add separate death sound
	core.sound_play({name="player_damage", gain = 1.0}, {pos=player:get_pos(), max_hear_distance=16}, true)
end)

-- DEPRECATION ZONE

function mcl_sounds.node_sound_dirt_defaults(table) -- This table is deprecated, and will be fully replaced with the gravel sound group in the future.
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_gravel_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_gravel_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_gravel_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_gravel_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_gravel_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_ice_defaults(table) -- This table is deprecated, and will be fully replaced with the glass sound group in the future.
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_glass_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_glass_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_glass_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_glass_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_glass_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end

function mcl_sounds.node_sound_leaves_defaults(table) -- This table is deprecated, and will be fully replaced with the grass sound group in the future.
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_grass_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_grass_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="mcl_sounds_grass_dig",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_grass_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="mcl_sounds_grass_footstep", gain=0.15, pitch=1.0}
	mcl_sounds.node_sound_defaults(table)
	return table
end
