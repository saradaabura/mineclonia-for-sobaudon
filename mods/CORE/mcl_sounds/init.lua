--
-- Sounds
--

mcl_sounds = {}

-- Placeholder Sound Group
-- Any nodes which don't specify any of the categories, will  automatically use the below table as a placeholder.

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


-- Amethyst Sound Group
-- Nodes: Block of Amethyst, Budding Amethyst

-- function mcl_sounds.node_sound_amethyst_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_amethyst_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_amethyst_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_amethyst_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_amethyst_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_amethyst_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Amethyst Cluster Sound Group
-- Nodes: Amethyst Cluster

-- function mcl_sounds.node_sound_amethyst_cluster_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_amethyst_cluster_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_amethyst_cluster_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_amethyst_cluster_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_amethyst_cluster_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_amethyst_cluster_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Ancient Debris Sound Group
-- Nodes: Ancient Debris

-- function mcl_sounds.node_sound_ancient_debris_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_ancient_debris_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_ancient_debris_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_ancient_debris_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_ancient_debris_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_ancient_debris_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Anvil Sound Group
-- Nodes: Anvil, Bell, Chipped Anvil, Damaged Anvil

-- function mcl_sounds.node_sound_anvil_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_anvil_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_anvil_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_anvil_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_anvil_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_anvil_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Azalea Sound Group
-- Nodes: Azalea

-- function mcl_sounds.node_sound_azalea_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_azalea_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_azalea_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_azalea_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_azalea_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_azalea_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Azalea Leaves Sound Group
-- Nodes: Azalea Leaves, Flowering Azalea Leaves

-- function mcl_sounds.node_sound_azalea_leaves_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_azalea_leaves_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_azalea_leaves_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_azalea_leaves_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_azalea_leaves_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_azalea_leaves_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Bamboo Sound Group
-- Nodes: Bamboo

-- function mcl_sounds.node_sound_bamboo_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_bamboo_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_bamboo_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_bamboo_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_bamboo_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_bamboo_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Bamboo Sapling Sound Group
-- Nodes: Bamboo Shoot

-- function mcl_sounds.node_sound_bamboo_sapling_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_bamboo_sapling_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_bamboo_sapling_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_bamboo_sapling_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_bamboo_sapling_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_bamboo_sapling_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Bamboo Wood Sound Type
-- Nodes: Block of Bamboo, Block of Stripped Bamboo, Bamboo Button, Bamboo Door, Bamboo Fence, Bamboo Fence Gate, Bamboo Mosaic, Bamboo Mosaic Slab,
-- Bamboo Mosaic Stairs, Bamboo Planks, Bamboo Pressure Plate, Bamboo Sign,Bamboo Slab, Bamboo Stairs, Bamboo Trapdoor, Bamboo Wall Sign

-- function mcl_sounds.node_sound_bamboo_wood_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_bamboo_wood_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_bamboo_wood_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_bamboo_wood_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_bamboo_wood_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_bamboo_wood_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Bamboo Wood Hanging Sign Sound Group
-- Nodes: Bamboo Hanging Sign, Bamboo Wall Hanging Sign

-- function mcl_sounds.node_sound_bamboo_wood_hanging_sign_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_bamboo_wood_hanging_sign_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_bamboo_wood_hanging_sign_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_bamboo_wood_hanging_sign_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_bamboo_wood_hanging_sign_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_bamboo_wood_hanging_sign_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Basalt Sound Group
-- Nodes: Basalt, Polished Basalt, Smooth Basalt

-- function mcl_sounds.node_sound_basalt_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_basalt_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_basalt_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_basalt_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_basalt_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_basalt_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Big Dripleaf Sound Group
-- Nodes: Big Dripleaf, Big Dripleaf Stem

-- function mcl_sounds.node_sound_big_dripleaf_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_big_dripleaf_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_big_dripleaf_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_big_dripleaf_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_big_dripleaf_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_big_dripleaf_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Bone Block Sound Group
-- Nodes: Bone Block

-- function mcl_sounds.node_sound_bone_block_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_bone_block_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_bone_block_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_bone_block_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_bone_block_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_bone_block_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Cactus Flower Sound Group
-- Nodes: Cactus Flower

-- function mcl_sounds.node_sound_cactus_flower_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_cactus_flower_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_cactus_flower_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_cactus_flower_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_cactus_flower_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_cactus_flower_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Calcite Sound Group
-- Nodes: Calcite

-- function mcl_sounds.node_sound_calcite_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_calcite_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_calcite_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_calcite_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_calcite_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_calcite_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Candle Sound Group
-- Nodes: Black Candle, Blue Candle, Brown Candle, Candle, Cyan Candle, Gray Candle, Green Candle, Light Blue Candle, Light Gray Candle,
-- Lime Candle, Magenta Candle, Orange Candle, Pink Candle, Purple Candle, Red Candle, White Candle, Yellow Candle

-- function mcl_sounds.node_sound_candle_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_candle_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_candle_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_candle_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_candle_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_candle_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Cave Vines Sound Group
-- Nodes: Cave Vines, Cave Vines Plant

-- function mcl_sounds.node_sound_cave_vines_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_cave_vines_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_cave_vines_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_cave_vines_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_cave_vines_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_cave_vines_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Chain Sound Group
-- Nodes: All Copper Chains, Iron Chain

-- function mcl_sounds.node_sound_chain_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_chain_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_chain_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_chain_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_chain_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_chain_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Cherry Leaves Sound Group
-- Nodes: Cherry Leaves

-- function mcl_sounds.node_sound_cherry_leaves_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_cherry_leaves_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_cherry_leaves_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_cherry_leaves_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_cherry_leaves_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_cherry_leaves_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Cherry Sapling Sound Group
-- Nodes: Cherry Sapling

-- function mcl_sounds.node_sound_cherry_sapling‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_cherry_sapling‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_cherry_sapling‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_cherry_sapling‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_cherry_sapling‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_cherry_sapling‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Cherry Wood Sound Group:
-- Nodes: Cherry Button, Cherry Door, Cherry Fence, Cherry Fence Gate, Cherry Log, Cherry Planks, Cherry Pressure Plate, Cherry Sign,
-- Cherry Slab, Cherry Stairs, Cherry Trapdoor, Cherry Wall Sign, Cherry Wood, Stripped Cherry Log, Stripped Cherry Wood

-- function mcl_sounds.node_sound_cherry_wood_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_cherry_wood_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_cherry_wood_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_cherry_wood_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_cherry_wood_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_cherry_wood_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Cherry Wood Hanging Sign Sound Group
-- Nodes: Cherry Hanging Sign, Cherry Wall Hanging Sign

-- function mcl_sounds.node_sound_cherry_wood_hanging_sign_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_cherry_wood_hanging_sign_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_cherry_wood_hanging_sign_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_cherry_wood_hanging_sign_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_cherry_wood_hanging_sign_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_cherry_wood_hanging_sign_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Chiseled Bookshelf Sound Group
-- Nodes: All Shelves, Chiseled Bookshelf

-- function mcl_sounds.node_sound_chiseled_bookshelf_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_chiseled_bookshelf_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_chiseled_bookshelf_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_chiseled_bookshelf_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_chiseled_bookshelf_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_chiseled_bookshelf_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Cobweb Sound Group
-- Nodes: Cobweb

-- function mcl_sounds.node_sound_cobweb‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_cobweb‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_cobweb‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_cobweb‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_cobweb‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_cobweb‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Copper Sound Group
-- Nodes: All Chiseled Copper, All Copper Bars, All Copper Blocks, All Copper Chests, All Copper Doors, All Copper Golem Statues,
-- All Copper Trapdoors, All Cut Copper, All Cut Copper Slabs, All Cut Copper Stairs, All Lightning Rods

-- function mcl_sounds.node_sound_copper_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_copper_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_copper_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_copper_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_copper_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_copper_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Copper Bulb Sound Group
-- Nodes: All Copper Bulbs

-- function mcl_sounds.node_sound_copper_bulb_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_copper_bulb_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_copper_bulb_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_copper_bulb_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_copper_bulb_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_copper_bulb_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Copper Grate Sound Group
-- Nodes: All Copper Grates

-- function mcl_sounds.node_sound_copper_grate_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_copper_grate_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_copper_grate_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_copper_grate_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_copper_grate_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_copper_grate_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Coral Block Sound Group
-- Nodes: All Coral Blocks

-- function mcl_sounds.node_sound_coral_block‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_coral_block‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_coral_block‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_coral_block‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_coral_block‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_coral_block‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Creaking Heart Sound Group
-- Nodes: Creaking Heart

-- function mcl_sounds.node_sound_creaking_heart_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_creaking_heart_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_creaking_heart_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_creaking_heart_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_creaking_heart_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_creaking_heart_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Crop Sound Group
-- Nodes: Beetroots, Carrots, Pitcher Crop, Pitcher Plant, Potatoes, Torchflower Crop, Wheat

-- function mcl_sounds.node_sound_crop‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_crop‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_crop‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_crop‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_crop‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_crop‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Decorated Pot Sound Group
-- Nodes: Decorated Pot (popped off)

-- function mcl_sounds.node_sound_decorated_pot_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_decorated_pot_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_decorated_pot_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_decorated_pot_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_decorated_pot_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_decorated_pot_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Decorated Pot Cracked Sound Group
-- Nodes: Decorated Pot (shattered)

-- function mcl_sounds.node_sound_decorated_pot_cracked‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_decorated_pot_cracked‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_decorated_pot_cracked‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_decorated_pot_cracked‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_decorated_pot_cracked‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_decorated_pot_cracked‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Deepslate Sound Group
-- Nodes: Cobbled Deepslate, Cobbled Deepslate Slab, Cobbled Deepslate Stairs, Cobbled Deepslate Wall, Deepslate, Deepslate Coal Ore, Deepslate Copper Ore, Deepslate Diamond Ore,
-- Deepslate Emerald Ore, Deepslate Gold Ore, Deepslate Iron Ore, Deepslate Lapis Lazuli Ore, Deepslate Redstone Ore, Infested Deepslate, Reinfored Deepslate

-- function mcl_sounds.node_sound_deepslate_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_deepslate_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_deepslate_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_deepslate_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_deepslate_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_deepslate_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Deepslate Bricks Sound Group
-- Chiseled Deepslate, Cracked Deepslate Bricks, Deepslate Brick Slab, Deepslate Brick Stairs, Deepslate Brick Wall, Deepslate Bricks

-- function mcl_sounds.node_sound_deepslate_bricks_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_deepslate_bricks_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_deepslate_bricks_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_deepslate_bricks_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_deepslate_bricks_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_deepslate_bricks_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Deepslate Tiles Sound Group
-- Nodes: Cracked Deepslate Tiles, Deepslate Tile Slab, Deepslate Tile Stairs, Deepslate Tile Wall, Deepslate Tiles

-- function mcl_sounds.node_sound_deepslate_tiles‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_deepslate_tiles‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_deepslate_tiles‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_deepslate_tiles‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_deepslate_tiles‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_deepslate_tiles‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Dried Ghast Sound Group
-- Nodes: Dried Ghast

-- function mcl_sounds.node_sound_dried_ghast_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_dried_ghast_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_dried_ghast_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_dried_ghast_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_dried_ghast_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_dried_ghast_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Dripstone Block Sound Group
-- Nodes: Dripstone Block

-- function mcl_sounds.node_sound_dripstone_block_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_dripstone_block_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_dripstone_block_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_dripstone_block_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_dripstone_block_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_dripstone_block_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Empty Sound Group
-- Nodes: Bubble Column, Lava, Water

-- function mcl_sounds.node_sound_empty‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_empty‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_empty‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_empty‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_empty‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_empty‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Flowering Azalea Sound Group
-- Nodes: Flowering Azalea

-- function mcl_sounds.node_sound_flowering_azalea‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_flowering_azalea‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_flowering_azalea‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_flowering_azalea‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_flowering_azalea‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_flowering_azalea‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Froglight Sound Group
-- Nodes: Ochre Froglight, Pearlescent Froglight, Verdant Froglight

-- function mcl_sounds.node_sound_froglight_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_froglight_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_froglight_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_froglight_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_froglight_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_froglight_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Frogspawn Sound Group
-- Nodes: Frogspawn

-- function mcl_sounds.node_sound_frogspawn‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_frogspawn‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_frogspawn‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_frogspawn‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_frogspawn‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_frogspawn‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Fungus Sound Group
-- Nodes: Crimson Fungus, Warped Fungus

-- function mcl_sounds.node_sound_fungus_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_fungus_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_fungus_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_fungus_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_fungus_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_fungus_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Gilded Blackstone Sound Group
-- Nodes: Gilded Blackstone

-- function mcl_sounds.node_sound_gilded_blackstone‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_gilded_blackstone‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_gilded_blackstone‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_gilded_blackstone‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_gilded_blackstone‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_gilded_blackstone‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Glass Sound Group
-- Nodes: All Stained Glass, All Stained Glass Panes, Blue Ice, End Portal Frame, Frosted Ice, Glass, Glass Pane,
-- Glowstone, Ice, Nether Portal, Packed Ice, Redstone Lamp, Sea Lantern, Tinted Glass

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


-- Glow Lichen Sound Group
-- Nodes: Glow Lichen

-- function mcl_sounds.node_sound_glow_lichen_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_glow_lichen_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_glow_lichen_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_glow_lichen_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_glow_lichen_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_glow_lichen_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Grass Sound Group
-- Nodes: Acacia Leaves, Acacia Sapling, All Flowers, All Mushrooms, Birch Leaves, Birch Sapling, Bush, Closed Eyeblossom, Dark Oak Leaves,
-- Dark Oak Sapling, Dead Bush, Dirt Path, Dried Kelp Block, Fern, Grass Block, Hay Bale, Jungle Leaves, Jungle Sapling,
-- Large Fern, Mangrove Leaves, Mangrove Propagule, Mycelium, Oak Leaves, Oak Sapling, Open Eyeblossom, Pale Oak Leaves, Pale Oak Sapling,
-- Short Dry Grass, Short Grass, Spruce Leaves, Spruce Sapling, Sugar Cane, Tall Dry Grass, Tall Grass, Target, TNT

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


-- Gravel Sound Group
-- Nodes: Clay, Coarse Dirt, Dirt, Farmland, Gravel, Podzol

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


-- Hanging Roots Sound Group
-- Nodes: Hanging Roots

-- function mcl_sounds.node_sound_hanging_roots _defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_hanging_roots _dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_hanging_roots _place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_hanging_roots _dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_hanging_roots _slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_hanging_roots _footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Hanging Sign Sound Group
-- Nodes: Acacia Hanging Sign, Acacia Wall Hanging Sign, Birch Hanging Sign, Birch Wall Hanging Sign, Dark Oak Hanging Sign, Dark Oak Wall Hanging Sign, Jungle Hanging Sign, Jungle Wall Hanging Sign,
-- Mangrove Hanging Sign, Mangrove Wall Hanging Sign, Oak Hanging Sign, Oak Wall Hanging Sign, Pale Oak Hanging Sign, Pale Oak Wall Hanging Sign, Spruce Hanging Sign, Spruce Wall Hanging Sign

-- function mcl_sounds.node_sound_hanging_sign_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_hanging_sign_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_hanging_sign_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_hanging_sign_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_hanging_sign_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_hanging_sign_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Hard Crop Sound Group
-- Nodes: Attached Melon Stem, Attached Pumpkin Stem, Melon Stem, Pumpkin Stem

-- function mcl_sounds.node_sound_hard_crop‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_hard_crop‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_hard_crop‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_hard_crop‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_hard_crop‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_hard_crop‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Heavy Core Sound Group
-- Nodes: Heavy Core

-- function mcl_sounds.node_sound_heavy_core_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_heavy_core_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_heavy_core_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_heavy_core_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_heavy_core_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_heavy_core_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Honey Block Sound Group
-- Nodes: Honey Block

-- function mcl_sounds.node_sound_honey_block_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_honey_block_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_honey_block_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_honey_block_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_honey_block_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_honey_block_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Iron Sound Group
-- Nodes: Block of Iron, Heavy Weighted Pressure Plate, Iron Bars, Iron Door, Iron Trapdoor

-- function mcl_sounds.node_sound_iron_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_iron_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_iron_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_iron_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_iron_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_iron_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Ladder Sound Group
-- Nodes: Ladder

-- function mcl_sounds.node_sound_ladder_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_ladder_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_ladder_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_ladder_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_ladder_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_ladder_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Lantern Sound Group
-- Nodes: Lantern, Soul Lantern, All Copper Lanterns

-- function mcl_sounds.node_sound_lantern_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_lantern_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_lantern_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_lantern_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_lantern_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_lantern_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Large Amethyst Bud Sound Group
-- Nodes: Medium Amethyst Bud (BUG IN MINECRAFT; MEANT TO BE LARGE AMETHYST BUD!)

-- function mcl_sounds.node_sound_large_amethyst_bud_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_large_amethyst_bud_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_large_amethyst_bud_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_large_amethyst_bud_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_large_amethyst_bud_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_large_amethyst_bud_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Leaf Litter Sound Group
-- Nodes: Leaf Litter

-- function mcl_sounds.node_sound_leaf_litter_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_leaf_litter_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_leaf_litter_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_leaf_litter_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_leaf_litter_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_leaf_litter_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Lily Pad Sound Group
-- Nodes: Lily Pad

-- function mcl_sounds.node_sound_lily_pad‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_lily_pad‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_lily_pad‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_lily_pad‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_lily_pad‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_lily_pad‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Lodestone Sound Group
-- Nodes: Lodestone

-- function mcl_sounds.node_sound_lodestone_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_lodestone_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_lodestone_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_lodestone_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_lodestone_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_lodestone_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Mangrove Roots Sound Group
-- Nodes: Mangrove Roots

-- function mcl_sounds.node_sound_mangrove_roots_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_mangrove_roots_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_mangrove_roots_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_mangrove_roots_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_mangrove_roots_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_mangrove_roots_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Medium Amethyst Bud Sound Group
-- Nodes: Large Amethyst Bud (BUG IN MINECRAFT; MEANT TO BE MEDIUM AMETHYST BUD!)

-- function mcl_sounds.node_sound_medium_amethyst_bud_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_medium_amethyst_bud_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_medium_amethyst_bud_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_medium_amethyst_bud_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_medium_amethyst_bud_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_medium_amethyst_bud_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Metal Sound Group
-- Nodes: Activator Rail, Detector Rail, Block of Diamond, Block of Emerald, Block of Gold, Light Weighted Pressure Plate,
-- Hopper, Powered Rail, Rail, Block of Redstone, Sniffer Egg, Turtle Egg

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


-- Moss Sound Group
-- Nodes: Moss Block, Pale Moss Block

-- function mcl_sounds.node_sound_moss‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_moss‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_moss‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_moss‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_moss‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_moss‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Moss Carpet Sound Group:
-- Nodes: Moss Carpet, Pale Hanging Moss, Pale Moss Carpet

-- function mcl_sounds.node_sound_moss_carpet_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_moss_carpet_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_moss_carpet_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_moss_carpet_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_moss_carpet_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_moss_carpet_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Mud Sound Group
-- Nodes: Mud

-- function mcl_sounds.node_sound_mud_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_mud_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_mud_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_mud_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_mud_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_mud_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Mud Bricks Sound Group
-- Nodes: Mud Brick Slab, Mud Brick Stairs, Mud Brick Wall, Mud Bricks

-- function mcl_sounds.node_sound_mud_bricks_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_mud_bricks_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_mud_bricks_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_mud_bricks_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_mud_bricks_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_mud_bricks_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Muddy Mangrove Roots Sound Group
-- Nodes: Muddy Mangrove Roots

-- function mcl_sounds.node_sound_muddy_mangrove_roots_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_muddy_mangrove_roots_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_muddy_mangrove_roots_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_muddy_mangrove_roots_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_muddy_mangrove_roots_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_muddy_mangrove_roots_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Nether Bricks Sound Group
-- Nodes: Chiseled Nether Bricks, Cracked Nether Bricks, Nether Brick Fence, Nether Brick Slab, Nether Brick Stairs, Nether Brick Wall,
-- Nether Bricks, Red Nether Brick Slab, Red Nether Brick Stairs, Red Nether Brick Wall, Red Nether Bricks

-- function mcl_sounds.node_sound_nether_bricks‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_nether_bricks‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_nether_bricks‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_nether_bricks‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_nether_bricks‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_nether_bricks‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Nether Gold Ore Sound Group
-- Nodes: Nether Gold Ore

-- function mcl_sounds.node_sound_nether_gold_ore_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_nether_gold_ore_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_nether_gold_ore_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_nether_gold_ore_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_nether_gold_ore_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_nether_gold_ore_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Nether Ore Sound Group
-- Nodes: Nether Quartz Ore

-- function mcl_sounds.node_sound_nether_ore‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_nether_ore‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_nether_ore‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_nether_ore‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_nether_ore‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_nether_ore‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Nether Sprouts Sound Group
-- Nodes: Nether Sprouts

-- function mcl_sounds.node_sound_nether_sprouts_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_nether_sprouts_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_nether_sprouts_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_nether_sprouts_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_nether_sprouts_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_nether_sprouts_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Nether Wart Sound Group
-- Nodes: Nether Wart

-- function mcl_sounds.node_sound_nether_wart_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_nether_wart_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_nether_wart_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_nether_wart_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_nether_wart_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_nether_wart_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Nether Wood Sound Group
-- Nodes: Crimson Button, Crimson Door, Crimson Fence, Crimson Fence Gate, Crimson Planks, Crimson Pressure Plate, Crimson Sign, Crimson Slab, Crimson Stairs, Crimson Trapdoor, Crimson Wall Sign,
-- Warped Button, Warped Door, Warped Fence, Warped Fence Gate, Warped Planks, Warped Pressure Plate, Warped Sign, Warped Slab, Warped Stairs, Warped Trapdoor, Warped Wall Sign

-- function mcl_sounds.node_sound_nether_wood_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_nether_wood_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_nether_wood_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_nether_wood_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_nether_wood_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_nether_wood_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Nether Wood Hanging Sign Sound Group
-- Nodes: Crimson Hanging Sign, Crimson Wall Hanging Sign, Warped Hanging Sign, Warped Wall Hanging Sign

-- function mcl_sounds.node_sound_nether_wood_hanging_sign_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_nether_wood_hanging_sign_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_nether_wood_hanging_sign_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_nether_wood_hanging_sign_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_nether_wood_hanging_sign_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_nether_wood_hanging_sign_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Netherite Block Sound Group
-- Nodes: Block of Netherite

-- function mcl_sounds.node_sound_netherite_block‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_netherite_block‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_netherite_block‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_netherite_block‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_netherite_block‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_netherite_block‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Netherrack Sound Group
-- Nodes: Netherrack

-- function mcl_sounds.node_sound_netherrack_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_netherrack_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_netherrack_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_netherrack_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_netherrack_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_netherrack_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Nylium Sound Group
-- Nodes: Crimson Nylium, Warped Nylium

-- function mcl_sounds.node_sound_nylium_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_nylium_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_nylium_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_nylium_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_nylium_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_nylium_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Packed Mud Sound Group
-- Nodes: Packed Mud

-- function mcl_sounds.node_sound_packed_mud_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_packed_mud_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_packed_mud_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_packed_mud_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_packed_mud_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_packed_mud_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Pink Petals Sound Group
-- Nodes: Pink Petals, Wildflowers

-- function mcl_sounds.node_sound_pink_petals_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_pink_petals_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_pink_petals_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_pink_petals_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_pink_petals_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_pink_petals_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Pointed Dripstone Sound Group
-- Nodes: Pointed Dripstone

-- function mcl_sounds.node_sound_pointed_dripstone_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_pointed_dripstone_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_pointed_dripstone_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_pointed_dripstone_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_pointed_dripstone_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_pointed_dripstone_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Polished Deepslate Sound Group
-- Nodes: Polished Deepslate, Polished Deepslate Slab, Polished Deepslate Stairs, Polished Deepslate Wall

-- function mcl_sounds.node_sound_polished_deepslate‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_polished_deepslate‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_polished_deepslate‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_polished_deepslate‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_polished_deepslate‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_polished_deepslate‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Polished Tuff Sound Group
-- Nodes: Polished Tuff, Polished Tuff Slab, Polished Tuff Stairs, Polished Tuff Wall

-- function mcl_sounds.node_sound_polished_tuff_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_polished_tuff_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_polished_tuff_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_polished_tuff_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_polished_tuff_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_polished_tuff_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Powder Snow Sound Group
-- Nodes: Powder Snow

-- function mcl_sounds.node_sound_powder_snow_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_powder_snow_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_powder_snow_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_powder_snow_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_powder_snow_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_powder_snow_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Resin Sound Group
-- Nodes: Resin Clump, Block of Resin

-- function mcl_sounds.node_sound_resin_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_resin_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_resin_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_resin_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_resin_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_resin_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Resin Bricks Sound Group
-- Nodes: Chiseled Resin Bricks, Resin Brick Slab, Resin Brick Stairs, Resin Brick Wall, Resin Bricks

-- function mcl_sounds.node_sound_resin_bricks‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_resin_bricks‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_resin_bricks‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_resin_bricks‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_resin_bricks‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_resin_bricks‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Rooted Dirt Sound Group
-- Nodes: Rooted Dirt

-- function mcl_sounds.node_sound_rooted_dirt‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_rooted_dirt‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_rooted_dirt‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_rooted_dirt‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_rooted_dirt‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_rooted_dirt‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Roots Sound Group
-- Nodes: Crimson Roots, Warped Roots

-- function mcl_sounds.node_sound_roots_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_roots_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_roots_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_roots_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_roots_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_roots_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Sand Sound Group
-- Nodes: All Concrete Powder, Sand, Red Sand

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


-- Scaffolding Sound Group
-- Nodes: Scaffolding

-- function mcl_sounds.node_sound_scaffolding_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_scaffolding_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_scaffolding_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_scaffolding_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_scaffolding_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_scaffolding_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Sculk Sound Group
-- Nodes: Sculk

-- function mcl_sounds.node_sound_sculk_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_sculk_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_sculk_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_sculk_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_sculk_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_sculk_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Sculk Catalyst Sound Group
-- Nodes: Sculk Catalyst

-- function mcl_sounds.node_sound_sculk_catalyst_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_sculk_catalyst_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_sculk_catalyst_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_sculk_catalyst_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_sculk_catalyst_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_sculk_catalyst_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Sculk Sensor Sound Group
-- Nodes: Sculk Sensor, Calibrated Sculk Sensor

-- function mcl_sounds.node_sound_sculk_sensor_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_sculk_sensor_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_sculk_sensor_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_sculk_sensor_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_sculk_sensor_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_sculk_sensor_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Sculk Shrieker Sound Group
-- Nodes: Sculk Shrieker

-- function mcl_sounds.node_sound_sculk_shrieker_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_sculk_shrieker_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_sculk_shrieker_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_sculk_shrieker_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_sculk_shrieker_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_sculk_shrieker_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Sculk Vein Sound Group
-- Nodes: Sculk Vein

-- function mcl_sounds.node_sound_sculk_vein_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_sculk_vein_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_sculk_vein_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_sculk_vein_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_sculk_vein_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_sculk_vein_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Shroomlight Sound Group
-- Nodes: Shroomlight

-- function mcl_sounds.node_sound_shroomlight_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_shroomlight_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_shroomlight_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_shroomlight_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_shroomlight_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_shroomlight_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Slime Block Sound Group
-- Nodes: Sea Pickle, Slime

-- function mcl_sounds.node_sound_slime_block‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_slime_block‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_slime_block‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_slime_block‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_slime_block‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_slime_block‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Small Amethyst Bud Sound Group
-- Nodes: Small Amethyst Bud

-- function mcl_sounds.node_sound_small_amethyst_bud_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_small_amethyst_bud_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_small_amethyst_bud_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_small_amethyst_bud_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_small_amethyst_bud_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_small_amethyst_bud_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Small Dripleaf Sound Group
-- Nodes: Small Dripleaf

-- function mcl_sounds.node_sound_small_dripleaf‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_small_dripleaf‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_small_dripleaf‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_small_dripleaf‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_small_dripleaf‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_small_dripleaf‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Snow Sound Group
-- Nodes: Snow, Snow Block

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


-- Soul Sand Sound Group
-- Nodes: Soul Sand

-- function mcl_sounds.node_sound_soul_sand_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_soul_sand_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_soul_sand_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_soul_sand_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_soul_sand_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_soul_sand_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Soul Soil Sound Group
-- Nodes: Soul Soil

-- function mcl_sounds.node_sound_soul_soil_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_soul_soil_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_soul_soil_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_soul_soil_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_soul_soil_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_soul_soil_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Spawner Sound Group
-- Nodes: Monster Spawner

-- function mcl_sounds.node_sound_spawner‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_spawner‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_spawner‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_spawner‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_spawner‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_spawner‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Sponge Sound Group
-- Nodes: Sponge

-- function mcl_sounds.node_sound_sponge_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_sponge_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_sponge_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_sponge_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_sponge_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_sponge_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Spore Blossom Sound Group
-- Nodes: Spore Blossom

-- function mcl_sounds.node_sound_spore_blossom_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_spore_blossom_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_spore_blossom_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_spore_blossom_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_spore_blossom_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_spore_blossom_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Stem Sound Group
-- Nodes: Crimson Hyphae, Crimson Stem, Stripped Crimson Hyphae, Stripped Crimson Stem,
-- Stripped Warped Hyphae, Stripped Warped Stem, Warped Hyphae, Warped Stem

-- function mcl_sounds.node_sound_stem_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_stem_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_stem_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_stem_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_stem_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_stem_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Stone Sound Group
-- Nodes: Air‌, Andesite, Andesite Slab, Andesite Stairs, Andesite Wall, Barrier‌, Beacon‌, Bedrock
-- All Concrete, All Glazed Terracotta, All Shulker Boxes, All Terracotta, Blackstone, Blackstone Slab, Blackstone Stairs, Blackstone Wall
-- Blast Furnace, Brewing Stand, Brick Slab, Brick Stairs‌, Brick Wall, Bricks‌, Cauldron‌, Cave Air‌
-- All Command Blocks‌, Redstone Comparator‌, Chiseled Polished Blackstone, Chiseled Quartz Block, Chiseled Red Sandstone, Chiseled Sandstone, Chiseled Stone Bricks, Block of Coal
-- Coal Ore, Cobblestone, Cobblestone Slab, Cobblestone Stairs‌, Cobblestone Wall, Conduit, Copper Ore, Cracked Polished Blackstone Bricks
-- Cracked Stone Bricks, Crafter, Creeper Head, Creeper Wall Head, Crying Obsidian, Cut Red Sandstone, Cut Red Sandstone Slab, Cut Sandstone
-- Cut Sandstone Slab, Dark Prismarine, Dark Prismarine Slab, Dark Prismarine Stairs, All Dead Coral, All Dead Coral Blocks, Diamond Ore, Diorite
-- Diorite Slab, Diorite Stairs, Diorite Wall, Dispenser, Dragon Egg, Dragon Head, Dragon Wall Head, Dropper
-- Emerald Ore, Enchanting Table‌, End Gateway‌, End Portal‌, End Stone, End Stone Brick Slab, End Stone Brick Stairs, End Stone Brick Wall
-- End Stone Bricks, Ender Chest‌, Flower Pot‌, Furnace, Gold Ore, Granite, Granite Slab, Granite Stairs
-- Granite Wall, Grindstone, Infested Chiseled Stone Bricks, Infested Cobblestone, Infested Cracked Stone Bricks, Infested Mossy Stone Bricks, Infested Stone, Infested Stone Bricks
-- Iron Ore, Jigsaw Block‌, Block of Lapis Lazuli, Lapis Lazuli Ore, Lava Cauldron‌, Lever‌, Light, Magma Block
-- Mossy Cobblestone, Mossy Cobblestone Slab, Mossy Cobblestone Stairs, Mossy Cobblestone Wall, Mossy Stone Brick Slab, Mossy Stone Brick Stairs, Mossy Stone Brick Wall, Mossy Stone Bricks
-- Moving Piston‌, Observer‌, Obsidian, Petrified Oak Slab, Piglin Head, Piglin Wall Head, Piston, Piston Head‌
-- Player Head, Player Wall Head, Polished Andesite, Polished Andesite Slab, Polished Andesite Stairs, Polished Blackstone, Polished Blackstone Brick Slab, Polished Blackstone Brick Stairs
-- Polished Blackstone Brick Wall, Polished Blackstone Bricks, Polished Blackstone Button, Polished Blackstone Pressure Plate, Polished Blackstone Slab, Polished Blackstone Stairs, Polished Blackstone Wall, Polished Diorite
-- Polished Diorite Slab, Polished Diorite Stairs, Polished Granite, Polished Granite Slab, Polished Granite Stairs, Potted Acacia Sapling, Potted Allium‌, Potted Azalea Bush‌
-- Potted Azure Bluet‌, Potted Bamboo‌, Potted Birch Sapling‌, Potted Blue Orchid‌, Potted Brown Mushroom‌, Potted Cactus‌, Potted Cherry Sapling‌, Potted Closed Eyeblossom‌
-- Potted Cornflower‌, Potted Crimson Fungus‌, Potted Crimson Roots‌, Potted Dandelion‌, Potted Dark Oak Sapling‌, Potted Dead Bush‌, Potted Fern‌, Potted Flowering Azalea Bush‌
-- Potted Jungle Sapling‌, Potted Lily of the Valley‌, Potted Mangrove Propagule‌, Potted Oak Sapling‌, Potted Open Eyeblossom‌, Potted Orange Tulip‌, Potted Oxeye Daisy‌, Potted Pale Oak Sapling‌
-- Potted Pink Tulip‌, Potted Poppy‌, Potted Red Mushroom‌, Potted Red Tulip‌, Potted Spruce Sapling‌, Potted Torchflower‌, Potted Warped Fungus‌, Potted Warped Roots‌
-- Potted White Tulip‌, Potted Wither Rose‌, Powder Snow Cauldron‌, Prismarine, Prismarine Brick Slab, Prismarine Brick Stairs, Prismarine Bricks, Prismarine Slab
-- Prismarine Stairs, Prismarine Wall, Purpur Block, Purpur Pillar, Purpur Slab, Purpur Stairs‌, Block of Quartz, Quartz Bricks
-- Quartz Pillar, Quartz Slab, Quartz Stairs‌, Block of Raw Copper, Block of Raw Gold, Block of Raw Iron, Red Sandstone, Red Sandstone Slab
-- Red Sandstone Stairs‌, Red Sandstone Wall, Redstone Ore, Redstone Dust‌, Redstone Repeater‌, Respawn Anchor‌, Sandstone, Sandstone Slab
-- Sandstone Stairs‌, Sandstone Wall, Skeleton Skull, Skeleton Wall Skull, Smoker, Smooth Quartz, Smooth Quartz Slab, Smooth Quartz Stairs
-- Smooth Red Sandstone, Smooth Red Sandstone Slab, Smooth Red Sandstone Stairs, Smooth Sandstone, Smooth Sandstone Slab, Smooth Sandstone Stairs, Smooth Stone, Smooth Stone Slab
-- Sticky Piston, Stone, Stone Brick Slab, Stone Brick Stairs‌, Stone Brick Wall, Stone Bricks, Stone Button, Stone Pressure Plate
-- Stone Slab, Stone Stairs, Stonecutter, Structure Block‌, Structure Void‌, Tripwire‌, Void Air‌, Wither Skeleton Skull, Wither Skeleton Wall Skull, Zombie Head, Zombie Wall Head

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


-- Suspicious Gravel Sound Group
-- Nodes: Suspicious Gravel

-- function mcl_sounds.node_sound_suspicious_gravel_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_suspicious_gravel_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_suspicious_gravel_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_suspicious_gravel_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_suspicious_gravel_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_suspicious_gravel_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Suspicious Sand Sound Group
-- Nodes: Suspicious Sand

-- function mcl_sounds.node_sound_suspicious_sand_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_suspicious_sand_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_suspicious_sand_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_suspicious_sand_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_suspicious_sand_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_suspicious_sand_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Sweet Berry Bush Sound Group
-- Nodes: Firefly Bush, Sweet Berry Bush

-- function mcl_sounds.node_sound_sweet_berry_bush_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_sweet_berry_bush_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_sweet_berry_bush_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_sweet_berry_bush_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_sweet_berry_bush_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_sweet_berry_bush_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Trial Spawner Sound Group
-- Nodes: Trial Spawner

-- function mcl_sounds.node_sound_trial_spawner_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_trial_spawner_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_trial_spawner_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_trial_spawner_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_trial_spawner_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_trial_spawner_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Tuff Sound Group
-- Nodes: Chiseled Tuff, Tuff, Tuff Slab, Tuff Stairs, Tuff Wall

-- function mcl_sounds.node_sound_tuff_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_tuff_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_tuff_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_tuff_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_tuff_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_tuff_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Tuff Bricks Sound Group
-- Nodes: Chiseled Tuff Bricks, Tuff Brick Slab, Tuff Brick Stairs, Tuff Brick Wall, Tuff Bricks

-- function mcl_sounds.node_sound_tuff_bricks_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_tuff_bricks_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_tuff_bricks_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_tuff_bricks_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_tuff_bricks_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_tuff_bricks_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Twisting Vines Sound Group
-- Nodes:

-- function mcl_sounds.node_sound_twisting_vines‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_twisting_vines‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_twisting_vines‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_twisting_vines‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_twisting_vines‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_twisting_vines‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Vault Sound Group
-- Nodes: Vault

-- function mcl_sounds.node_sound_vault_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_vault_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_vault_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_vault_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_vault_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_vault_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Vine Sound Group
-- Nodes: Vines

-- function mcl_sounds.node_sound_vine‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_vine‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_vine‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_vine‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_vine‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_vine‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Wart Block Sound Group
-- Nodes: Nether Wart Block, Warped Wart Block

-- function mcl_sounds.node_sound_wart_block‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_wart_block‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_wart_block‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_wart_block‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_wart_block‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_wart_block‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Weeping Vines Sound Group
-- Nodes: Twisting Vines, Twisting Vines Plant, Weeping Vines, Weeping Vines Plant

-- function mcl_sounds.node_sound_weeping_vines_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_weeping_vines_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_weeping_vines_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_weeping_vines_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_weeping_vines_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_weeping_vines_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Wet Grass Sound Group
-- Nodes: All Coral, All Coral Fans, Kelp, Kelp Plant, Seagrass, Tall Seagrass

-- function mcl_sounds.node_sound_wet_grass‌_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_wet_grass‌_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_wet_grass‌_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_wet_grass‌_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_wet_grass‌_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_wet_grass‌_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Wet Sponge Sound Group
-- Nodes: Wet Sponge

-- function mcl_sounds.node_sound_wet_sponge_defaults(table)
-- 	table = table or {}
-- 	table.dug = table.dug or
-- 		{name="mcl_sounds_wet_sponge_dug",      gain=1.0, pitch=0.8}
-- 	table.place = table.place or
-- 		{name="mcl_sounds_wet_sponge_place",    gain=1.0, pitch=0.8}
-- 	table.dig = table.dig or
-- 		{name="mcl_sounds_wet_sponge_dig",      gain=0.25, pitch=0.5}
-- -- 	table.slam = table.slam or
-- -- 		{name="mcl_sounds_wet_sponge_slam",     gain=0.5,  pitch=0.75}
-- 	table.footstep = table.footstep or
-- 		{name="mcl_sounds_wet_sponge_footstep", gain=0.15, pitch=1.0}
-- 	mcl_sounds.node_sound_defaults(table)
-- 	return table
-- end


-- Wood Sound Group
-- Nodes: Acacia Button, Acacia Door, Acacia Fence, Acacia Fence Gate, Acacia Log, Acacia Planks, Acacia Pressure Plate, Acacia Sign, Acacia Slab, Acacia Stairs
-- Acacia Trapdoor, Acacia Wall Sign, Acacia Wood, Attached Melon Stem, Attached Pumpkin Stem, Barrel, Bee Nest‌, Beehive‌, Birch Button, Birch Door
-- Birch Fence, Birch Fence Gate, Birch Log, Birch Planks, Birch Pressure Plate, Birch Sign, Birch Slab, Birch Stairs, Birch Trapdoor, Birch Wall Sign
-- Birch Wood, All Banners, All Beds, Bookshelf, All Mushroom Blocks, Campfire, Cartography Table, Carved Pumpkin, Chest, Chorus Flower‌
-- Chorus Plant‌, Cocoa, Composter, Crafting Table, Dark Oak Button, Dark Oak Door, Dark Oak Fence, Dark Oak Fence Gate, Dark Oak Log, Dark Oak Planks
-- Dark Oak Pressure Plate, Dark Oak Sign, Dark Oak Slab, Dark Oak Stairs, Dark Oak Trapdoor, Dark Oak Wall Sign, Dark Oak Wood, Daylight Detector, End Rod, Fletching Table
-- Jack o'Lantern, Jukebox, Jungle Button, Jungle Door, Jungle Fence, Jungle Fence Gate, Jungle Log, Jungle Planks, Jungle Pressure Plate, Jungle Sign
-- Jungle Slab, Jungle Stairs, Jungle Trapdoor, Jungle Wall Sign, Jungle Wood, Lectern, Loom, Mangrove Button, Mangrove Door, Mangrove Fence
-- Mangrove Fence Gate, Mangrove Log, Mangrove Planks, Mangrove Pressure Plate, Mangrove Sign, Mangrove Slab, Mangrove Stairs, Mangrove Trapdoor, Mangrove Wall Sign, Mangrove Wood
-- Melon, Mushroom Stem, Note Block, Oak Button, Oak Door, Oak Fence, Oak Fence Gate, Oak Log, Oak Planks, Oak Pressure Plate
-- Oak Sign, Oak Slab, Oak Stairs, Oak Trapdoor, Oak Wall Sign, Oak Wood, Pale Oak Button, Pale Oak Door, Pale Oak Fence, Pale Oak Fence Gate
-- Pale Oak Log, Pale Oak Planks, Pale Oak Pressure Plate, Pale Oak Sign, Pale Oak Slab, Pale Oak Stairs, Pale Oak Trapdoor, Pale Oak Wall Sign, Pale Oak Wood, Pumpkin
-- Redstone Torch, Redstone Wall Torch, Smithing Table, Soul Campfire, Soul Torch, Soul Wall Torch, Spruce Button, Spruce Door, Spruce Fence, Spruce Fence Gate
-- Spruce Log, Spruce Planks, Spruce Pressure Plate, Spruce Sign, Spruce Slab, Spruce Stairs, Spruce Trapdoor, Spruce Wall Sign, Spruce Wood, Stripped Acacia Log
-- Stripped Acacia Wood, Stripped Birch Log, Stripped Birch Wood, Stripped Dark Oak Log, Stripped Dark Oak Wood, Stripped Jungle Log, Stripped Jungle Wood, Stripped Mangrove Log, Stripped Mangrove Wood, Stripped Oak Log
-- Stripped Oak Wood, Stripped Pale Oak Log, Stripped Pale Oak Wood, Stripped Spruce Log, Stripped Spruce Wood, Torch, Trapped Chest, Tripwire Hook, Wall Torch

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


-- Wool Sound Group
-- Nodes: Cake with Black Candle, All Carpets, All Wool, Cake with Blue Candle, Cake with Brown Candle, Cactus
-- Cake, Cake with Candle, Cake with Cyan Candle, Fire‌, Cake with Gray Candle, Cake with Green Candle
-- Cake with Light Blue Candle, Cake with Light Gray Candle, Cake with Lime Candle, Cake with Magenta Candle, Cake with Orange Candle, Cake with Pink Candle
-- Cake with Purple Candle, Cake with Red Candle, Soul Fire‌, Cake with White Candle, Cake with Yellow Candle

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


-- MISCELLANEOUS SOUND GROUPS AND STUFF

function mcl_sounds.node_sound_water_defaults(table) -- NOTE: These sounds should get reimplemented in another way, but this will do for now.
	table = table or {}
	table.dug = table.dug or
		{name="mcl_sounds_water_dug",      gain=1.0,  pitch=0.8}
	table.place = table.place or
		{name="mcl_sounds_water_place",    gain=1.0,  pitch=0.8}
	table.dig = table.dig or
		{name="",      gain=0.25, pitch=0.5}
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
	table.dig = table.dig or
		{name="",      gain=0.25, pitch=0.5}
-- 	table.slam = table.slam or
-- 		{name="mcl_sounds_lava_slam",     gain=0.5,  pitch=0.75}
	table.footstep = table.footstep or
		{name="", gain=0.15, pitch=1.0}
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
