local S = core.get_translator(core.get_current_modname())

-- TODO: Don't pop up on screen
mcl_advancements.register_advancement("mcl:husbandry/root", {
	display = {
		title = S("Husbandry"),
		-- TODO: Description etc
		description = S("Eat something"),
		icon = "mcl_honey_honey_bottle.png",
		type = "task",
	},
	subscribed = {"mcl:eat_item"},
	on_trackable = function(_, stack)
		core.debug(stack:get_name())
		return true
	end
})

-- TODO: Use trackables
-- Triggered in mcl_fishing
mcl_advancements.register_advancement("mcl:husbandry/reel_in_fish", {
	parent = "mcl:husbandry/root",
	display = {
		title = S("Fishy Business"),
		description = S("Catch a fish.\nHint: Catch a fish, salmon, clownfish, or pufferfish."),
		icon = "mcl_fishing_fishing_rod.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

local fish_list = {
	"salmon",
	"cod",
	"pufferfish",
	"tropical_fish"
}
mcl_advancements.register_advancement("mcl:husbandry/catch_fish_in_bucket", {
	parent = "mcl:husbandry/reel_in_fish",
	display = {
		title = S("Tactical Fishing"),
		description = S("Catch a fish... without a fishing rod!"),
		-- TODO: Change icon?
		icon = "pufferfish_bucket.png",
		type = "task",
	},
	subscribed = {"mcl:fill_bucket"},
	on_trackable = function(_, stack)
		local fish = stack:get_definition()._mcl_buckets_fish
		return fish and table.indexof(fish_list, fish) ~= -1
	end
})

mcl_advancements.register_advancement("mcl:husbandry/catch_axolotl_in_bucket", {
	parent = "mcl:husbandry/catch_fish_in_bucket",
	display = {
		title = S("The Cutest Predator"),
		description = S("Catch an Axolotl with a bucket!"),
		icon = "axolotl_bucket.png",
		type = "task",
	},
	subscribed = {"mcl:fill_bucket"},
	on_trackable = function(_, stack)
		return stack:get_name() == "mcl_buckets:bucket_axolotl"
	end,
})

-- TODO: The Healing Power of Friendship

-- TODO: The Parrots and the Bats
-- TODO: Two by Two

mcl_advancements.register_advancement("mcl:husbandry/silk_touch_nest", {
	parent = "mcl:husbandry/root",
	display = {
		title = S("Total Beelocation"),
		description = S("Move a bee nest, with 3 bees inside, using a silk touch enchanted tool."),
		icon = "mcl_beehives_bee_nest_front_honey.png",
		type = "task",
		group = "Husbandry",
	},
	subscribed = {"mcl:dig_bee_nest"},
	on_trackable = function(_, details)
		-- TODO: Should only trigger when there are 3 bees inside
		-- currently this doesn't mean anything as there are no bees
		return mcl_enchanting.has_enchantment(details.wielditem, "silk_touch")
		and details.wielditem:get_name() ~= "mcl_enchanting:book_enchanted"
	end
})

-- TODO: Should only trigger on specific animals
-- TODO: Update all the images and descriptions
mcl_advancements.register_advancement("mcl:husbandry/tame_animal", {
	parent = "mcl:husbandry/root",
	display = {
		title		= S("Best Friends Forever"),
		description	= S("Tame an animal using food"),
		icon		= "default_cobble.png",
		type = "task",
	},
	subscribed = {"mcl:tame_animal"},
	on_trackable = function()
		return true -- Taming any animal works
	end
})

-- TODO: icon
mcl_advancements.register_advancement("mcl:husbandry/tame_all_wolves", {
	parent = "mcl:husbandry/tame_animal",
	display = {
		title		= S("The Whole Pack"),
		description	= S("Tame all Wolf variants"),
		icon		= "default_cobble.png",
		type = "task",
	},
	subscribed = {"mcl:tame_animal"},
	initial_state = {},
	on_trackable = function(_, animal, progress)
		if animal.name ~= "mobs_mc:wolf" then return false, progress end
		progress[animal._wolf_variant] = true

		return mcl_util.check_keys_present(mobs_mc.wolf_variants, progress), progress
	end
})

mcl_advancements.register_advancement("mcl:husbandry/tame_all_cats", {
	parent = "mcl:husbandry/tame_animal",
	display = {
		title		= S("A Complete Catalogue"),
		description	= S("Tame all Cat variants"),
		icon		= "default_cobble.png",
		type = "task",
	},
	subscribed = {"mcl:tame_animal"},
	initial_state = {},
	on_trackable = function(_, animal, progress)
		if animal.name ~= "mobs_mc:cat" then return false, progress end
		progress[animal._cat_variant] = true

		return mcl_util.check_keys_present(mobs_mc.cat_variants, progress), progress
	end
})

-- TODO: Good as New (requires feature)
-- TODO: Shear Brilliance (requires feature)

-- TODO: Whatever Floats Your Goat (requires feature)

-- TODO: Use trackables
-- Triggered in mcl_beehives
mcl_advancements.register_advancement("mcl:husbandry/safely_collect_honey", {
	parent = "mcl:husbandry/root",
	display = {
		title = S("Bee Our Guest"),
		description = S("Use a campfire to collect a bottle of honey from a beehive without aggrivating the bees inside."),
		icon = "mcl_honey_honey_bottle.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- TODO: Use trackables (item used on node)
-- Triggered in mcl_copper decaychains.lua
-- TODO Add new triggers for using the crafting table
-- to allow multiple targets for a single trigger.
-- Allow adding secondary crafting triggers here.
mcl_advancements.register_advancement("mcl:husbandry/wax_on", {
	parent = "mcl:husbandry/safely_collect_honey",
	display = {
		title = S("Wax On"),
		description = S("Apply honeycomb to a copper block to protect it from the elements."),
		icon = "mcl_honey_honeycomb.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- TODO: Use trackables (item used on node)
mcl_advancements.register_advancement("mcl:husbandry/wax_off", {
	parent = "mcl:husbandry/wax_on",
	display = {
		title = S("Wax Off"),
		description = S("Scrape wax off of a copper block."),
		icon = "default_tool_stoneaxe.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- TODO: Use trackables
-- TODO: Should trigger when glow ink sac used on sign
mcl_advancements.register_advancement("mcl:husbandry/make_sign_glow", {
	parent = "mcl:husbandry/root",
	display = {
		title = S("Glow and Behold!"),
		description = S("Craft a glow item frame."),
		icon = "mcl_itemframes_glow_item_frame.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

-- TODO: You've Got a Friend in Me (requires feature)
-- TODO: Birthday Song (requires feature)

-- TODO: Bukkit Bukkit (requires feature)
-- TODO: When the Squad Hops into Town (requires feature)
-- TODO: With Our Powers Combined (requires feature)

-- TODO: Stay Hydrated (requires feature)

-- TODO: A Seedy Place

local balanced_diet_foods = {
	"mcl_core:apple",
	"mcl_mushrooms:mushroom_stew",
	"mcl_farming:bread",
	"mcl_mobitems:porkchop",
	"mcl_mobitems:cooked_porkchop",
	"mcl_core:apple_gold",
	"mcl_core:apple_gold_enchanted",
	"mcl_fishing:fish_raw",
	"mcl_fishing:salmon_raw",
	"mcl_fishing:clownfish_raw",
	"mcl_fishing:pufferfish_raw",
	"mcl_fishing:fish_cooked",
	"mcl_fishing:salmon_cooked",
	"mcl_mobitems:beef",
	"mcl_mobitems:cooked_beef",
	"mcl_mobitems:chicken",
	"mcl_mobitems:cooked_chicken",
	"mcl_mobitems:rotten_flesh",
	"mcl_mobitems:spider_eye",
	"mcl_farming:carrot_item",
	"mcl_farming:potato_item",
	"mcl_farming:potato_item_baked",
	"mcl_farming:potato_item_poison",
	"mcl_farming:carrot_item_gold",
	"mcl_farming:pumpkin_pie",
	"mcl_mobitems:rabbit",
	"mcl_mobitems:cooked_rabbit",
	"mcl_mobitems:mutton",
	"mcl_mobitems:cooked_mutton",
	"mcl_end:chorus_fruit",
	"mcl_farming:beetroot_item",
	"mcl_farming:beetroot_soup",
	"mcl_ocean:dried_kelp",
	"mcl_sus_stew:stew",
	"mcl_farming:sweet_berry",
	"mcl_honey:honey_bottle",
	"mcl_lush_caves:glow_berry",
}

mcl_advancements.register_advancement("mcl:husbandry/eat_all_foods", {
	-- TODO: Should be "a seedy place"
	parent = "mcl:husbandry/root",
	display = {
		title = S("A Balanced Diet"),
		-- TODO: Description etc
		description = S("Eat everything"),
		icon = "mcl_honey_honey_bottle.png",
		type = "task",
		group = "Husbandry",
	},
	subscribed = {"mcl:eat_item"},
	initial_state = {},
	on_trackable = function(_, stack, state)
		local name = stack:get_name()
		state[name] = true

		return mcl_util.check_keys_present(balanced_diet_foods, state), state
	end
})

mcl_advancements.register_advancement("mcl:husbandry/netherite_hoe", {
	-- TODO: Should be "a seedy place"
	parent = "mcl:husbandry/root",
	display = {
		title = S("Serious Dedication"),
		description = S("Use a Netherite Ingot to upgrade a hoe, and then completely reevaluate your life choices."),
		icon = "farming_tool_netheritehoe.png",
		type = "challenge",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack)
		local name = stack:get_name()
		return name == "mcl_farming:hoe_netherite" or name == "mcl_farming:hoe_netherite_enchanted"
	end
})

-- TODO: Smells Interesting (requires feature)
-- TODO: Little Sniffs (requires feature)
-- TODO: Planting the Past (requires feature)

-- TODO: Uh Oh (requires feature)
