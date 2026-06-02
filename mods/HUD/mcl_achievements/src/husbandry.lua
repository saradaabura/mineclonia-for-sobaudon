local S = core.get_translator(core.get_current_modname())

-- TODO: Husbandry root advancement

-- TODO: Stay Hydrated

-- TODO: Use trackables
-- Triggered in mcl_beehives
awards.register_achievement("mcl:bee_our_guest", {
	title = S("Bee Our Guest"),
	description = S("Use a campfire to collect a bottle of honey from a beehive without aggrivating the bees inside."),
	icon = "mcl_honey_honey_bottle.png",
	type = "Advancement",
	group = "Husbandry",
})

-- TODO: Use trackables
awards.register_achievement("mcl:total_beelocation", {
	title = S("Total Beelocation"),
	description = S("Move a bee nest, with 3 bees inside, using a silk touch enchanted tool."),
	icon = "mcl_beehives_bee_nest_front_honey.png",
	type = "Advancement",
	group = "Husbandry",
})

-- TODO: The Parrots and the Bats
-- TODO: Two by Two

-- TODO: You've Got a Friend in Me (requires feature)
-- TODO: Birthday Song (requires feature)

-- TODO: Whatever Floats Your Goat (requires feature)

-- TODO: Should only trigger on specific animals
-- TODO: Update all the images and descriptions
mcl_achievements.register_achievement("mcl:tameAnimal", {
	title		= S("Best Friends Forever"),
	description	= S("Tame an animal using food"),
	icon		= "default_cobble.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:tame_animal"},
	on_trackable = function()
		return true -- Taming any animal works
	end
})

mcl_achievements.register_achievement("mcl:tameAllCats", {
	title		= S("A Complete Catalogue"),
	description	= S("Tame all Cat variants"),
	icon		= "default_cobble.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:tame_animal"},
	initial_state = {},
	on_trackable = function(_, animal, progress)
		if animal.name ~= "mobs_mc:cat" then return false, progress end
		progress[animal._cat_variant] = true

		-- Check whether the advancement has been completed
		for variant_name, _ in pairs(mobs_mc.cat_variants) do
			if not progress[variant_name] then return false, progress end
		end

		return true, progress
	end
})

-- TODO: icon
mcl_achievements.register_achievement("mcl:tameAllWolves", {
	title		= S("The Whole Pack"),
	description	= S("Tame all Wolf variants"),
	icon		= "default_cobble.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:tame_animal"},
	initial_state = {},
	on_trackable = function(_, animal, progress)
		if animal.name ~= "mobs_mc:wolf" then return false, progress end
		progress[animal._wolf_variant] = true

		-- Check whether the advancement has been completed
		for variant_name, _ in pairs(mobs_mc.wolf_variants) do
			if not progress[variant_name] then return false, progress end
		end

		return true, progress
	end
})

-- TODO: Glow and Behold


-- TODO: Use trackables
-- Triggered in mcl_fishing
awards.register_achievement("mcl:fishyBusiness", {
	title = S("Fishy Business"),
	description = S("Catch a fish.\nHint: Catch a fish, salmon, clownfish, or pufferfish."),
	icon = "mcl_fishing_fishing_rod.png",
	type = "Advancement",
	group = "Husbandry",
})

-- TODO: Bukkit Bukkit (requires feature)
-- TODO: When the Squad Hops into Town (requires feature)
-- TODO: With Our Powers Combined (requires feature)

-- TODO: Uh Oh (requires feature)

-- TODO: Smells Interesting (requires feature)
-- TODO: Little Sniffs (requires feature)
-- TODO: Planting the Past (requires feature)

-- TODO: A Seedy Place

-- TODO: Use trackables
-- Triggered in mcl_copper decaychains.lua
-- TODO Add new triggers for using the crafting table
-- to allow multiple targets for a single trigger.
-- Allow adding secondary crafting triggers here.
awards.register_achievement("mcl:wax_on", {
	title = S("Wax On"),
	description = S("Apply honeycomb to a copper block to protect it from the elements."),
	icon = "mcl_honey_honeycomb.png",
	type = "Advancement",
	group = "Husbandry",
})

-- TODO: Use trackables
awards.register_achievement("mcl:wax_off", {
	title = S("Wax Off"),
	description = S("Scrape wax off of a copper block."),
	icon = "default_tool_stoneaxe.png",
	type = "Advancement",
	group = "Husbandry",
})

-- TODO: Use trackables
awards.register_achievement("mcl:tacticalFishing", {
	title = S("Tactical Fishing"),
	description = S("Catch a fish... without a fishing rod!"),
	icon = "pufferfish_bucket.png",
	type = "Advancement",
	group = "Husbandry",
})


-- TODO: A Balanced Diet

mcl_achievements.register_achievement("mcl:seriousDedication", {
	title = S("Serious Dedication"),
	description = S("Use a Netherite Ingot to upgrade a hoe, and then completely reevaluate your life choices."),
	icon = "farming_tool_netheritehoe.png",
	type = "Challenge",
	group = "Husbandry",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack)
		local name = stack:get_name()
		return name == "mcl_farming:hoe_netherite" or name == "mcl_farming:hoe_netherite_enchanted"
	end
})

-- TODO: Use trackables
awards.register_achievement("mcl:cutestPredator", {
	title = S("The Cutest Predator"),
	description = S("Catch an Axolotl with a bucket!"),
	icon = "axolotl_bucket.png",
	type = "Advancement",
	group = "Husbandry",
})

-- TODO: The Healing Power of Friendship

-- TODO: Good as New (requires feature)
-- TODO: Shear Brilliance (requires feature)
