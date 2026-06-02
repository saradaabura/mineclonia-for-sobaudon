local S = core.get_translator(core.get_current_modname())

-- TODO: Make trackable
awards.register_achievement("mcl:theNether", {
	title = S("The Nether"),
	description = S("Bring summer clothes.\nHint: Enter the Nether."),
	icon = "mcl_nether_netherrack.png",
	type = "Advancement",
	group = "Nether",
})


-- TODO: Make trackable
awards.register_achievement ("mcl:return_to_sender", {
	title = S ("Return to Sender"),
	description = S ("Destroy a Ghast with a Fireball"),
	icon = "mcl_fire_fire_charge.png",
	type = "Advancement",
	group = "Nether",
	reward_xp = 50,
})


if mcl_levelgen.levelgen_enabled or mcl_levelgen.enable_ersatz then
	awards.register_achievement ("mcl:those_were_the_days", {
		title = S ("Those Were The Days"),
		description = S ("Enter a Bastion Remnant"),
		icon = core.inventorycube ("mcl_blackstone_top.png"),
		type = "Advancement",
		group = "Nether",
		trigger = {
			type = "structure",
			structure = "mcl_levelgen:bastion_remnant",
		},
	})

	awards.register_achievement ("mcl:a_terrible_fortress", {
		title = S ("A Terrible Fortress"),
		description = S ("Break your way into a Nether Fortress"),
		icon = core.inventorycube ("mcl_nether_nether_brick.png"),
		type = "Advancement",
		group = "Nether",
		trigger = {
			type = "structure",
			structure = "mcl_levelgen:nether_fortress",
		},
	})
end


mcl_achievements.register_achievement("mcl:hiddenInTheDepths", {
	title = S("Hidden in the Depths"),
	description = S("Pick up an Ancient Debris from the floor."),
	icon = "mcl_nether_ancient_debris_side.png",
	type = "Advancement",
	group = "Nether",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, itemname) return itemname == "mcl_nether:ancient_debris" end
})

-- TODO: Subspace bubble

mcl_achievements.register_achievement("mcl:whosCuttingOnions", {
	title = S("Who is Cutting Onions?"),
	description = S("Pick up a crying obsidian from the floor."),
	icon = "default_obsidian.png^mcl_core_crying_obsidian.png",
	type = "Advancement",
	group = "Nether",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, itemname) return itemname == "mcl_core:crying_obsidian" end
})

-- TODO: Oh Shiny

-- TODO: This Boat Has Legs

-- TODO: Uneasy Alliance

-- TODO: War Pigs

-- TODO: Cover Me In Debris

-- TODO: Spooky Scary Skeleton

mcl_achievements.register_achievement("mcl:blazeRod", {
	title = S("Into Fire"),
	description = S("Pick up a blaze rod from the floor."),
	icon = "mcl_mobitems_blaze_rod.png",
	type = "Advancement",
	group = "Nether",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, itemname) return itemname == "mcl_mobitems:blaze_rod" end
})

-- TODO: Use trackables
awards.register_achievement("mcl:notQuiteNineLives", {
	title = S('Not Quite "Nine" Lives'),
	description = S("Charge a Respawn Anchor to the maximum."),
	icon = "respawn_anchor_side4.png",
	type = "Advancement",
	group = "Nether",
})

-- TODO: Feels Like Home

-- TODO: Hot Tourist Destinations

-- TODO: Use trackables
awards.register_achievement("mcl:witheringHeights", {
	title = S("Withering Heights"),
	description = S("Summon the wither from the dead."),
	icon = "mcl_mobitems_nether_star.png",
	type = "Advancement",
	group = "Nether",
})

-- TODO: Use trackables
-- Triggered in mcl_brewing
awards.register_achievement("mcl:localBrewery", {
	title = S("Local Brewery"),
	description = S("Brew a Potion.\nHint: Take a potion or glass bottle out of the brewing stand."),
	icon = "mcl_potions_potion_overlay.png^[colorize:#F82423:"..tostring(127).."^mcl_potions_potion_bottle.png",
	type = "Advancement",
	group = "Nether",
})

-- TODO: Use trackables
--Triggered in mcl_beacons
awards.register_achievement("mcl:beacon", {
	title = S("Bring Home the Beacon"),
	description = S("Use a beacon."),
	icon = "beacon_achievement_icon.png",
	type = "Advancement",
	group = "Nether",
})

-- TODO: Use trackables
awards.register_achievement("mcl:maxed_beacon", {
	title = S("Beaconator"),
	description = S("Use a fully powered beacon."),
	icon = "beacon_achievement_icon.png",
	type = "Goal",
	group = "Nether",
})


-- TODO: A Furious Cocktail
-- TODO: How Did We Get Here?
