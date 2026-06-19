local S = core.get_translator(core.get_current_modname())

-- TODO: Don't pop up on screen
mcl_advancements.register_advancement("mcl:nether/root", {
	display = {
		title = S("The Nether"),
		description = S("Bring summer clothes.\nHint: Enter the Nether."),
		icon = "mcl_nether_netherrack.png",
		type = "task",
	},
	subscribed = {"mcl:change_dimension"},
	on_trackable = function(_, details) return details.to == "nether" end,
})

-- TODO: This Boat Has Legs
-- TODO: Feels Like Home


-- FIXME: This currently works but has the wrong logic, see "Adventuring Time"

local required_nether_biomes = {
	"BasaltDeltas",
	"CrimsonForest",
	"NetherWastes",
	"SoulSandValley",
	"WarpedForest"
}
local required_nether_biomes_expanded

core.register_on_mods_loaded(function()
	-- TODO: Is there an array map function, or a more efficient way to do this?
	required_nether_biomes_expanded = {}
	for _, biome_shortname in ipairs(required_nether_biomes) do
		local expanded_biomes = mcl_biome_dispatch.build_biome_list({biome_shortname})
		table.insert(required_nether_biomes_expanded, expanded_biomes)
	end
end)


mcl_advancements.register_advancement("mcl:nether/all_nether_biomes", {
	-- TODO: Make the parent "this boat has legs"
	parent = "mcl:nether/root",
	display = {
		title = S("Hot Tourist Destinations"),
		-- TODO: Description, icon etc
		description = S("Visit all nether biomes"),
		icon = "mcl_mobitems_nether_star.png",
		type = "task",
	},
	subscribed = {"mcl:location"},
	initial_state = {},
	---@param progress table
	on_trackable = function (_, location, progress)
		local biome = mcl_biome_dispatch.get_biome_name(location)
		-- TODO: Can biome ever be nil?
		if not biome then return false end
		if not progress[biome] then
			core.debug(progress)
			core.debug(biome) end
		progress[biome] = true

		return mcl_util.check_keys_present_alternatives(required_nether_biomes_expanded, progress), progress
	end
})


mcl_advancements.register_advancement("mcl:nether/ancient_debris", {
	parent = "mcl:nether/root",
	display = {
		title = S("Hidden in the Depths"),
		description = S("Pick up an Ancient Debris from the floor."),
		icon = "mcl_nether_ancient_debris_side.png",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_nether:ancient_debris" end
})

mcl_advancements.register_advancement("mcl:nether/full_netherite_armor", {
	parent = "mcl:nether/ancient_debris",
	display = {
		title = S("Cover Me in Debris"),
		-- TODO: Description
		description = S("DESCRIPTION IS TODO"),
		icon = "mcl_armor_inv_chestplate_netherite.png",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function (_, stack, _, player)
		local name = stack:get_name()
		local netherite_armor_pieces = {
			"mcl_armor:helmet_netherite",
			"mcl_armor:chestplate_netherite",
			"mcl_armor:leggings_netherite",
			"mcl_armor:boots_netherite",
		}

		-- First check that the new item is netherite armor, because that might be faster?
		local item_is_netherite_armor = false
		for _, armor_piece in ipairs(netherite_armor_pieces) do
			if name == armor_piece or name == armor_piece .. "_enchanted" then
				item_is_netherite_armor = true
				break
			end
		end
		if not item_is_netherite_armor then return false end

		-- Check if all 4 pieces of netherite armor are in the inventory
		local inv = player:get_inventory()
		local valid_lists = {"armor", "main", "offhand"}
		for _, armor_piece in ipairs(netherite_armor_pieces) do
			local inv_contains_piece = false
			for _, listname in ipairs(valid_lists) do
				if inv:contains_item(listname, armor_piece) or inv:contains_item(listname, armor_piece .. "_enchanted") then
					inv_contains_piece = true
					core.debug("Got " .. armor_piece)
					break
				end
			end
			if not inv_contains_piece then return false end
		end

		return true
	end
})

mcl_advancements.register_advancement("mcl:nether/crying_obsidian", {
	parent = "mcl:nether/root",
	display = {
		title = S("Who is Cutting Onions?"),
		description = S("Pick up a crying obsidian from the floor."),
		icon = "default_obsidian.png^mcl_core_crying_obsidian.png",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_core:crying_obsidian" end
})

-- TODO: Use trackables
mcl_advancements.register_advancement("mcl:nether/charge_respawn_anchor", {
	parent = "mcl:nether/crying_obsidian",
	display = {
		title = S('Not Quite "Nine" Lives'),
		description = S("Charge a Respawn Anchor to the maximum."),
		icon = "respawn_anchor_side4.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- TODO: Make trackable (combat)
mcl_advancements.register_advancement("mcl:nether/return_ghast_fireball", {
	parent = "mcl:nether/root",
	display = {
		title = S ("Return to Sender"),
		description = S ("Destroy a Ghast with a Fireball"),
		icon = "mcl_fire_fire_charge.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end,
	rewards = {
		experience = 50
	}
})

-- TODO: Uneasy Alliance (combat)

-- TODO: Subspace bubble

-- TODO: Oh Shiny


-- TODO: If new structures levelgen is not enabled, then we can't give an advancement
-- for entering a fortress. So all of the children of the fortress advancement must
-- use the parent "mcl:nether/root" instead

local fortress_parent = "mcl:nether/root"
if mcl_levelgen.levelgen_enabled or mcl_levelgen.enable_ersatz then
	fortress_parent = "mcl:nether/enter_fortress"
	mcl_advancements.register_advancement("mcl:nether/enter_fortress", {
		parent = "mcl:nether/root",
		display = {
			title = S ("A Terrible Fortress"),
			description = S ("Break your way into a Nether Fortress"),
			icon = core.inventorycube ("mcl_nether_nether_brick.png"),
			type = "task",
		},
		subscribed = {},
		on_trackable = function() return false end,
		-- TODO: Use trackable
		trigger = {
			type = "structure",
			structure = "mcl_levelgen:nether_fortress",
		},
	})
end

mcl_advancements.register_advancement("mcl:nether/blaze_rod", {
	parent = fortress_parent,
	display = {
		title = S("Into Fire"),
		description = S("Pick up a blaze rod from the floor."),
		icon = "mcl_mobitems_blaze_rod.png",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_mobitems:blaze_rod" end
})

mcl_advancements.register_advancement("mcl:nether/use_brewing_stand", {
	parent = "mcl:nether/blaze_rod",
	display = {
		title = S("Local Brewery"),
		-- TODO: Description
		description = S("Brew a Potion.\nHint: Take a potion or glass bottle out of the brewing stand."),
		icon = "mcl_potions_potion_overlay.png^[colorize:#F82423:"..tostring(127).."^mcl_potions_potion_bottle.png",
		type = "task",
	},
	subscribed = {"mcl:take_item_from_brewing_stand"},
	on_trackable = function(_, stack)
		core.debug(stack:to_string())
		-- To match MC, we accept any item taken (e.g. empty bottle) not just potions
		return true
	end
})

local required_potion_effects = {
	"fire_resistance",
	"infested",
	"invisibility",
	"leaping",
	"night_vision",
	"oozing",
	"poison",
	"regeneration",
	"resistance",
	"slow_falling",
	"slowness",
	"swiftness",
	"strength",
	-- TODO: Water breathing
	"weakness",
	"weaving",
	"wind_charged"
}

mcl_advancements.register_advancement("mcl:nether/all_potions", {
	parent = "mcl:nether/use_brewing_stand",
	display = {
		title = S("A Furious Cocktail"),
		-- TODO: Description etc
		description = S("Have all the potion effects at once"),
		icon = "beacon_achievement_icon.png",
		type = "task",
	},
	subscribed = {"mcl:effects_changed"},
	on_trackable = function(_, details)
		core.debug(dump(details))

		return mcl_util.check_keys_present(required_potion_effects, details.effects)
	end
})

local required_all_effects = {
	"absorption",
	"bad_omen",
	"blindness",
	-- TODO: Breath of the Nautilus
	"conduit_power",
	"darkness",
	"dolphin_grace",
	"fatigue",
	"fire_resistance",
	"glowing",
	"haste",
	"hero_of_village",
	"hunger",
	"infested",
	"invisibility",
	"leaping",
	"levitation",
	"nausea",
	"night_vision",
	"oozing",
	"poison",
	-- TODO: Raid omen
	"regeneration",
	"resistance",
	"slow_falling",
	"slowness",
	"strength",
	"swiftness",
	-- TODO: Trial omen
	-- TODO: Water breathing
	"weakness",
	"weaving",
	"wind_charged",
	"withering",
}

mcl_advancements.register_advancement("mcl:nether/all_effects", {
	parent = "mcl:nether/all_potions",
	display = {
		title = S("How Did We Get Here?"),
		-- TODO: Description etc
		description = S("Have all the effects at once"),
		icon = "beacon_achievement_icon.png",
		type = "task",
	},
	subscribed = {"mcl:effects_changed"},
	on_trackable = function(_, details)
		return mcl_util.check_keys_present(required_all_effects, details.effects)
	end
})


mcl_advancements.register_advancement("mcl:nether/wither_skeleton_skull", {
	parent = fortress_parent,
	display = {
		title = S("Spooky Scary Skeleton"),
		-- TODO: Description, icon, type
		description = S("Pick up a blaze rod from the floor."),
		icon = "mcl_mobitems_blaze_rod.png",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_heads:wither_skeleton" end
})

mcl_advancements.register_advancement("mcl:nether/summon_wither", {
	parent = "mcl:nether/wither_skeleton_skull",
	display = {
		title = S("Withering Heights"),
		description = S("Summon the wither from the dead."),
		icon = "mcl_mobitems_nether_star.png",
		type = "task",
	},
	subscribed = {"mcl:summon_entity"},
	on_trackable = function (_, entity) return entity.name == "mobs_mc:wither" end
})

mcl_advancements.register_advancement("mcl:nether/construct_beacon", {
	parent = "mcl:nether/summon_wither",
	display = {
		title = S("Bring Home the Beacon"),
		description = S("Use a beacon."),
		icon = "beacon_achievement_icon.png",
		type = "task",
	},
	subscribed = {"mcl:construct_beacon"},
	on_trackable = function (_, details)
		return details.level >= 1
	end
})

mcl_advancements.register_advancement("mcl:nether/construct_full_beacon", {
	parent = "mcl:nether/construct_beacon",
	display = {
		title = S("Beaconator"),
		description = S("Use a fully powered beacon."),
		icon = "beacon_achievement_icon.png",
		type = "goal",
	},
	subscribed = {"mcl:construct_beacon"},
	on_trackable = function (_, details) return details.level >= 4 end
})


if mcl_levelgen.levelgen_enabled or mcl_levelgen.enable_ersatz then
	mcl_advancements.register_advancement("mcl:nether/enter_bastion", {
		parent = "mcl:nether/root",
		display = {
			title = S ("Those Were The Days"),
			description = S ("Enter a Bastion Remnant"),
			icon = core.inventorycube ("mcl_blackstone_top.png"),
			type = "task",
		},
		subscribed = {},
		on_trackable = function() return false end,
		-- TODO: Use trackable
		trigger = {
			type = "structure",
			structure = "mcl_levelgen:bastion_remnant",
		},
	})
end

-- TODO: War Pigs
