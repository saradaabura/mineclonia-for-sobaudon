local S = core.get_translator(core.get_current_modname())

mcl_advancements.register_advancement("mcl:adventure/root", {
	display = {
		-- TODO: desc etc.
		title = S("Adventure"),
		description = S("Adventure, exploration and combat"),
		icon = "default_tool_steelsword.png",
		type = "task",
	},
	subscribed = {"mcl:kill_entity", "mcl:player_is_killed"},
	on_trackable = function () return true end
})


-- TODO: Heart Transplanter (requires feature)

-- TODO: Use trackables, should trigger upon kill (maybe it does)
mcl_advancements.register_advancement("mcl:adventure/kill_raid_captain", {
	display = {
		title = S("Voluntary Exile"),
		description = S("Kill a raid captain. Maybe consider staying away from the local villages for the time being..."),
		icon = "mcl_potions_effect_bad_omen.png",
		type = "task",
		hidden = true
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- TODO: Use trackables
-- Triggered in mcl_compass
mcl_advancements.register_advancement("mcl:adventure/use_lodestone", {
	display = {
		title = S("Country Lode, Take Me Home"),
		description = S("Use a compass on a Lodestone."),
		icon = "lodestone_side4.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- Checks if the player is looking at an entity with the name `entity_name`
-- Returns true iff the first thing in a raycast a distance of 100 nodes
-- in the player's look direction (ignoring liquid nodes) is an object
-- which has an associated luaentity with the name property equal to `entity_name`
-- TODO: Should this ignore liquid nodes?
local function is_looking_at_entity(player, entity_name)
	local looked_at_thing = mcl_util.get_thing_in_sightline(player, 100, true, false, nil)
	if looked_at_thing and looked_at_thing.type == "object" then
		local looked_at_entity = looked_at_thing.ref:get_luaentity()
		return looked_at_entity and looked_at_entity.name == entity_name
	end
end

mcl_advancements.register_advancement("mcl:adventure/spyglass_at_parrot", {
	display = {
		title = S("Is It a Bird?"),
		-- TODO: Description etc.
		description = S("Look at a Parrot through a Spyglass"),
		icon = "lodestone_side4.png",
		type = "task",
	},
	subscribed = {"mcl:using_item"},
	on_trackable = function(_, details, _, player)
		return details.stack:get_name() == "mcl_spyglass:spyglass"
		and is_looking_at_entity(player, "mobs_mc:parrot")
	end
})

mcl_advancements.register_advancement("mcl:adventure/spyglass_at_ghast", {
	display = {
		title = S("Is It a Balloon?"),
		-- TODO: Description etc.
		description = S("Look at a Ghast through a Spyglass"),
		icon = "lodestone_side4.png",
		type = "task",
	},
	subscribed = {"mcl:using_item"},
	on_trackable = function(_, details, _, player)
		return details.stack:get_name() == "mcl_spyglass:spyglass"
		and is_looking_at_entity(player, "mobs_mc:ghast")
	end
})

mcl_advancements.register_advancement("mcl:adventure/spyglass_at_dragon", {
	display = {
		title = S("Is It a Plane?"),
		-- TODO: Description etc.
		description = S("Look at a the Ender Dragon through a Spyglass"),
		icon = "lodestone_side4.png",
		type = "task",
	},
	subscribed = {"mcl:using_item"},
	on_trackable = function(_, details, _, player)
		return details.stack:get_name() == "mcl_spyglass:spyglass"
		and is_looking_at_entity(player, "mobs_mc:dragon_piece")
	end
})

-- TODO: Should this be kill as in final blow or kill assists?
mcl_advancements.register_advancement("mcl:adventure/kill_monster", {
	display = {
		title = S("Monster Hunter"),
		description = S("Kill a monster."),
		icon = "default_tool_steelsword.png",
		type = "task",
	},
	subscribed = {"mcl:kill_entity"},
	on_trackable = function (_, details)
		return details.entity.type == "monster"
	end
})

local monsters_hunted_monsters = {
	{"mobs_mc:blaze"},
	{"mobs_mc:cave_spider"},
	{"mobs_mc:creeper", "mobs_mc:creeper_charged"},
	{"mobs_mc:baby_drowned","mobs_mc:drowned"},
	{"mobs_mc:guardian_elder"},
	{"mobs_mc:enderdragon"},
	{"mobs_mc:enderman"},
	{"mobs_mc:endermite"},
	{"mobs_mc:evoker"},
	{"mobs_mc:ghast"},
	{"mobs_mc:guardian"},
	{"mobs_mc:hoglin","mobs_mc:baby_hoglin"},
	{"mobs_mc:husk","mobs_mc:baby_husk"},
	{"mobs_mc:magma_cube_small","mobs_mc:magma_cube_big","mobs_mc:magma_cube_tiny"},
	{"mobs_mc:piglin"},
	{"mobs_mc:piglin_brute"},
	{"mobs_mc:pillager"},
	{"mobs_mc:ravager"},
	{"mobs_mc:shulker"},
	{"mobs_mc:silverfish"},
	{"mobs_mc:skeleton"},
	{"mobs_mc:slime_big","mobs_mc:slime_small","mobs_mc:slime_tiny"},
	{"mobs_mc:spider"},
	{"mobs_mc:stray"},
	{"mobs_mc:vex"},
	{"mobs_mc:vindicator"},
	{"mobs_mc:witch"},
	{"mobs_mc:wither"},
	{"mobs_mc:witherskeleton"},
	{"mobs_mc:zoglin","mobs_mc:baby_zoglin"},
	{"mobs_mc:zombie","mobs_mc:baby_zombie"},
	-- TODO: zombie horse (the mob exists but doesn't yet spawn naturally)
	-- Also if it's added it needs either type monster, or to be manually checked for in the update function
	-- {"mobs_mc:zombie_horse"},
	{"mobs_mc:villager_zombie"},
	{"mobs_mc:zombified_piglin"},
}

mcl_advancements.register_advancement("mcl:adventure/kill_all_monsters", {
	display = {
		title = S("Monsters Hunted"),
		description = S("Kill one of every monster."),
		icon = "default_tool_steelsword.png",
		type = "task",
	},
	subscribed = {"mcl:kill_entity"},
	initial_state = {},
	on_trackable = function (_, details, state)
		local entity = details.entity
		if entity.type ~= "monster" then return false, state end
		state[entity.name] = true

		core.debug(dump(state))
		return mcl_util.check_keys_present_alternatives(monsters_hunted_monsters, state), state
	end
})

-- TODO: The Power of Books (requires feature)

mcl_advancements.register_advancement("mcl:adventure/trade", {
	display = {
		title = S("What A Deal!"),
		description = S("Successfully trade with a Villager."),
		icon = "mcl_core_emerald.png",
		type = "task",
	},
	subscribed = {"mcl:villager_trade"},
	on_trackable = function() return true end,
})

mcl_advancements.register_advancement("mcl:adventure/trade_high_up", {
	display = {
		title = S("Star Trader"),
		-- TODO: Description etc
		description = S("Successfully trade with a Villager."),
		icon = "mcl_core_emerald.png",
		type = "task",
	},
	subscribed = {"mcl:villager_trade"},
	on_trackable = function(_, _, _, player) return player:get_pos().y >= 319 end
})

mcl_advancements.register_advancement("mcl:adventure/trim_armor", {
	display = {
		title = S("Crafting a New Look"),
		description = S("Craft a trimmed armor at a Smithing Table"),
		icon = "dune_armor_trim_smithing_template.png",
		type = "task",
	},
	subscribed = {"mcl:use_smithing_table"},
	on_trackable = function(_, details)
		return mcl_armor.is_trimmed(details.output)
	end
})

local required_trims = {
	"mcl_armor:spire",
	"mcl_armor:snout",
	"mcl_armor:rib",
	"mcl_armor:ward",
	"mcl_armor:silence",
	"mcl_armor:vex",
	"mcl_armor:tide",
	"mcl_armor:wayfinder",
}

-- TODO: Should we remove old metadata added to player in relation to this advancement?
-- If so, do using below:
-- core.get_player_by_name(name):get_meta():set_string("mcl_smithing_table:achievement_trims", "")
mcl_advancements.register_advancement("mcl:adventure/trim_with_rarer_trims", {
	display = {
		title = S("Smithing with Style"),
		description = S("Apply these smithing templates at least once: Spire, Snout, Rib, Ward, Silence, Vex, Tide, Wayfinder"),
		icon = "silence_armor_trim_smithing_template.png",
		type = "task",
	},
	subscribed = {"mcl:use_smithing_table"},
	initial_state = {},
	on_trackable = function(_, details, progress)
		if not mcl_armor.is_trimmed(details.output) then return false, progress end

		progress[details.template:get_name()] = true
		return mcl_util.check_keys_present(required_trims, progress), progress
	end
})

-- TODO: Sticky Situation (requires feature) - honey blocks don't appear to be sticky on the side

-- TODO: Ol' Betsy (combat)

-- TODO: Surge Protector

-- TODO: Caves & Cliffs

-- TODO: Respecting the Remnants

-- TODO: Sneak 100 (requires feature)

mcl_advancements.register_advancement("mcl:adventure/sleep_in_bed", {
	display = {
		title = S("Sweet Dreams"),
		description = S("Sleep in a bed to change your respawn point."),
		icon = "mcl_beds_bed_red_inv.png",
		type = "task",
	},
	subscribed = {"mcl:lie_in_bed"},
	on_trackable = function() return true end
})

-- TODO: Untested
mcl_advancements.register_advancement("mcl:adventure/hero_of_the_village", {
	display = {
		title = S("Hero of the Village"),
		description = S("Successfully defend a village from a raid"),
		icon = "mcl_raids_hero_of_the_village_icon.png",
		type = "challenge",
	},
	subscribed = {"mcl:hero_of_the_village"},
	on_trackable = function() return true end,
	secret = true,
	rewards = {
		experience = 100
	},
})

-- TODO: Use trackables (combat)
mcl_advancements.register_advancement("mcl:adventure/throw_trident", {
	display = {
		title = S ("A Throwaway Joke"),
		description = S ([[Throw a Trident at something.
	Note: Throwing away your only weapon is not a good idea.]]),
		icon = "mcl_tridents_trident_item.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- TODO: It Spreads (combat)

-- TODO: Take aim (combat)

mcl_advancements.register_advancement("mcl:adventure/use_totem", {
	display = {
		title = S("Postmortal"),
		description = S("Use a Totem of Undying to cheat death."),
		icon = "mcl_totems_totem.png",
		type = "goal",
	},
	subscribed = {"mcl:use_totem"},
	on_trackable = function() return true end
})

-- TODO: Mob Kabob (requires feature) (combat)

mcl_advancements.register_advancement("mcl:adventure/summon_iron_golem", {
	display = {
		title = S("Hired Help"),
		-- TODO: Description & icon
		description = S("Respawn the Ender Dragon."),
		icon = "mcl_end_crystal_item.png",
		type = "goal",
	},
	subscribed = {"mcl:summon_entity"},
	on_trackable = function(_, entity)
		core.debug(entity.name)
		return entity.name == "mobs_mc:iron_golem" end,
})

-- TODO: Two Birds, One Arrow (requires feature)

-- TODO: Who's the pillager now? (combat)

-- TODO: Arbalistic (combat)

-- TODO: Careful Restoration

-- FIXME: This advancement is unobtainable and even if it were wouldn't work
-- Some of these required biomes are expanded to the empty array by mcl_biome_dispatch.build_biome_list
-- Also, the mappings in that function aren't correct for this use case
-- There are duplicate mappings e.g. ocean biomes are in the Ocean category and also the biome they are an ocean variant of
-- There are no biomes "Beach" is mapped to, but beach variants are in every biome separately
local required_overworld_biomes = {
	"Mesa",
	"BambooJungle",
	"Beach",
	"BirchForest",
	"CherryGrove",
	"ColdOcean",
	"DarkForest",
	"DeepColdOcean",
	"DeepDark",
	"DeepFrozenOcean",
	"DeepLukewarmOcean",
	"DeepOcean",
	"Desert",
	"DripstoneCaves",
	"ErodedMesa",
	"FlowerForest",
	"Forest",
	"FrozenOcean",
	"FrozenPeaks",
	"FrozenRiver",
	"Grove",
	"IceSpikes",
	"JaggedPeaks",
	"Jungle",
	"LukewarmOcean",
	"LushCaves",
	"MangroveSwamp",
	"Meadow",
	"MushroomIslands",
	"Ocean",
	"OldGrowthBirchForest",
	"OldGrowthPineTaiga",
	"OldGrowthSpruceTaiga",
	"PaleGarden",
	"Plains",
	"River",
	"Savannah",
	"SavannahPlateau",
	"SnowyBeach",
	"SnowyPlains",
	"SnowySlopes",
	"SnowyTaiga",
	"SparseJungle",
	"StonyPeaks",
	"StonyShore",
	"SunflowerPlains",
	"Swamp",
	"Taiga",
	"WarmOcean",
	"WindsweptForest",
	"WindsweptGravellyHills",
	"WindsweptHills",
	"WindsweptSavannah",
	"WoodedMesa",
}
local required_overworld_biomes_expanded

core.register_on_mods_loaded(function()
	-- TODO: Is there an array map function, or a more efficient way to do this?
	required_overworld_biomes_expanded = {}
	for _, biome_shortname in ipairs(required_overworld_biomes) do
		local expanded_biomes = mcl_biome_dispatch.build_biome_list({biome_shortname})
		table.insert(required_overworld_biomes_expanded, expanded_biomes)
	end
end)

mcl_advancements.register_advancement("mcl:adventure/all_overworld_biomes", {
	display = {
		title = S("Adventuring Time"),
		-- TODO: Description, icon etc
		description = S("Visit all overworld biomes"),
		icon = "mcl_mobitems_nether_star.png",
		type = "task",
	},
	subscribed = {"mcl:location"},
	initial_state = {},
	---@param progress table
	on_trackable = function (_, location, progress)
		local biome = mcl_biome_dispatch.get_biome_name(location)
		-- TODO: Can biome ever be nil?
		if not biome then return false, progress end
		if not progress[biome] then
			core.debug(dump(progress))
			core.debug(biome)
		end
		progress[biome] = true

		return mcl_util.check_keys_present_alternatives(required_overworld_biomes_expanded, progress), progress
	end

})

-- TODO: Sound of Music

-- TODO: Light as a Rabbit (requires bugfix of leather boots not preventing powdered snow sinking)

-- TODO: Use trackables
mcl_advancements.register_advancement("mcl:adventure/strike_villager_with_lightning", {
	display = {
		title = S ("Very Very Frightening"),
		description = S ([[Strike a Villager with lightning.]]),
		icon = "mcl_tridents_trident_item.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- TODO: Use trackables
-- TODO: Should only be skeleton
-- Triggered in mobs_mc/skeleton+stray.lua
mcl_advancements.register_advancement("mcl:adventure/snipe_skeleton", {
	display = {
		title = S("Sniper Duel"),
		-- TODO: The range should be 50, not 20. Nerfed because of reduced bow range
		description = S("Kill a skeleton, wither skeleton or stray by bow and arrow from a distance of at least 20 meters."),
		icon = "mcl_bows_bow.png",
		type = "challenge",
	},
	subscribed = {},
	on_trackable = function() return false end,
	rewards = {
		experience = 50
	}
})

-- TODO: Use trackables
mcl_advancements.register_advancement("mcl:adventure/bullseye", {
	display = {
		title = S("Bullseye"),
		description = S("Hit the bullseye of a target block from at least 30 blocks away."),
		icon = "mcl_target_target_side.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- TODO: Isn't It Scute (requires feature)

if mcl_levelgen.levelgen_enabled or mcl_levelgen.enable_ersatz then
	mcl_advancements.register_advancement("mcl:adventure/enter_trial_chamber", {
		display = {
			title = S("Mineclonia: Trial(s) edition"),
			description = S("Step foot in a Trial Chamber"),
			icon = core.inventorycube("mcl_vaults_vault_bottom.png"),
			type = "task",
		},
		subscribed = {},
		on_trackable = function() return false end,
		-- TODO: Use trackable
		trigger = {
			type = "structure",
			structure = "mcl_levelgen:trial_chambers",
		},
	})
end

-- TODO: Crafters Crafting Crafters (requires feature)

-- TODO: Lighten Up

-- TODO: Who Needs Rockets?

-- TODO: Under Lock and Key
-- TODO: Revaulting

-- TODO: Blowback (requires feature)

-- TODO: Over-Overkill
