local S = core.get_translator(core.get_current_modname())

-- TODO: Mineclonia root advancement

mcl_achievements.register_achievement("mcl:stoneAge", {
	title		= S("Stone Age"),
	description	= S("Mine a stone with new pickaxe."),
	icon		= "default_cobble.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack)
		return core.get_item_group(stack:get_name(), "cobble") ~= 0
	end
})


awards.register_achievement("mcl:buildBetterPickaxe", {
	title = S("Getting an Upgrade"),
	description = S("Craft a stone pickaxe using sticks and cobblestone."),
	icon = "default_tool_stonepick.png",
	trigger = {
		type = "craft",
		item = "mcl_tools:pick_stone",
		target = 1
	},
	type = "Advancement",
	group = "Overworld",
})

mcl_achievements.register_achievement("mcl:acquireIron", {
	title = S("Acquire Hardware"),
	description = S("Take an iron ingot from a furnace's output slot.\nHint: To smelt an iron ingot, put a fuel (like coal) and iron ore into a furnace."),
	icon = "default_steel_ingot.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function (_, stack) return stack:get_name() == "mcl_core:iron_ingot" end
})

mcl_achievements.register_achievement("mcl:ironArmor", {
	title = S("Suit Up"),
	-- TODO: Description
	description = S("Protect yourself with some iron armor"),
	icon = "mcl_armor_inv_chestplate_iron.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function (_, stack)
		local name = stack:get_name()
		local iron_armor_pieces = {
			"mcl_armor:helmet_iron",
			"mcl_armor:chestplate_iron",
			"mcl_armor:leggings_iron",
			"mcl_armor:boots_iron",
		}
		for _, armor_piece in ipairs(iron_armor_pieces) do
			if name == armor_piece or name == armor_piece .. "_enchanted" then
				return true
			end
		end
	end
})

mcl_achievements.register_achievement("mcl:diamondArmor", {
	title = S("Cover Me with Diamonds"),
	-- TODO: Description
	description = S("DESCRIPTION IS TODO"),
	icon = "mcl_armor_inv_chestplate_diamond.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function (_, stack)
		local name = stack:get_name()
		local diamond_armor_pieces = {
			"mcl_armor:helmet_diamond",
			"mcl_armor:chestplate_diamond",
			"mcl_armor:leggings_diamond",
			"mcl_armor:boots_diamond",
		}
		for _, armor_piece in ipairs(diamond_armor_pieces) do
			if name == armor_piece or name == armor_piece .. "_enchanted" then
				return true
			end
		end
	end
})

-- TODO: I don't think this works as the obtain_item trackable won't detect picking up lava in a bucket
mcl_achievements.register_achievement("mcl:hotStuff", {
	title		= S("Hot Stuff"),
	description	= S("Put lava in a bucket."),
	icon		= "bucket_lava.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_buckets:bucket_lava" end,
})

awards.register_achievement("mcl:buildIronPickaxe", {
	title = S("Isn't It Iron Pick"),
	description = S("Craft a iron pickaxe using sticks and iron."),
	icon = "default_tool_steelpick.png",
	trigger = {
		type = "craft",
		item = "mcl_tools:pick_iron",
		target = 1
	},
	type = "Advancement",
	group = "Overworld",
})

-- TODO: Not Today, Thank You
mcl_achievements.register_achievement("mcl:blockProjectileWithShield", {
	title		= S("Not Today, Thank You"),
	-- TODO: Description
	description	= S("Deflect a projectile with your shield"),
	icon		= "mcl_shield_48.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:player_is_hurt"},
	on_trackable = function(_, details)
		core.debug(dump(details))
	end,
})

mcl_achievements.register_achievement("mcl:obsidian", {
	title		= S("Ice Bucket Challenge"),
	description	= S("Obtain an obsidian block."),
	icon		= "default_obsidian.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_core:obsidian" end,
})

mcl_achievements.register_achievement("mcl:diamonds", {
	title = S("DIAMONDS!"),
	description = S("Pick up a diamond from the floor."),
	icon = "mcl_core_diamond_ore.png",
	type = "Advancement",
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_core:diamond" end
})

mcl_achievements.register_achievement("mcl:enterNether", {
	title = S("We Need to Go Deeper"),
	description = S("Use obsidian and a fire starter to construct a Nether portal, then enter it"),
	icon = "mcl_fire_flint_and_steel.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:change_dimension"},
	on_trackable = function(_, details) return details.to == "nether" end,
})

mcl_achievements.register_achievement("mcl:enchanter", {
	title = S("Enchanter"),
	description = S("Enchant an item using an Enchantment Table."),
	icon = "mcl_enchanting_book_enchanted.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:enchant_item"},
	on_trackable = function() return true end,
})

mcl_achievements.register_achievement("mcl:zombie_doctor", {
	title = S("Zombie Doctor"),
	description = S("Use a golden apple on a zombie villager under the Weakness effect; the advancement is granted when the zombie villager converts into a villager."),
	icon = "mcl_core_apple_golden.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:cure_zombie_villager"},
	on_trackable = function() return true end
})

if mcl_levelgen.levelgen_enabled or mcl_levelgen.enable_ersatz then
	awards.register_achievement ("mcl:eye_spy", {
		title = S ("Eye Spy"),
		description = S ("Follow an Eye of Ender"),
		icon = "mcl_end_ender_eye.png",
		type = "Advancement",
		group = "Overworld",
		trigger = {
			type = "structure",
			structure = "mcl_levelgen:stronghold",
		},
	})
end

mcl_achievements.register_achievement("mcl:enterEndPortal", {
	title = S("The End?"),
	description = S("Or the beginning?\nHint: Enter an end portal."),
	icon = "mcl_end_end_stone.png",
	type = "Advancement",
	group = "Overworld",
	subscribed = {"mcl:change_dimension"},
	on_trackable = function(_, details)
		return details.to == "end" end,
})
