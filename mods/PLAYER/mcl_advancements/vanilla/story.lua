local S = core.get_translator(core.get_current_modname())

mcl_advancements.register_advancement("mcl:story/root", {
	display = {
		title		= S("Mineclonia"),
		description	= S("TODO"),
		icon		= core.inventorycube(
			"mcl_core_grass_block_top.png^[multiply:#597d2a",
			"default_dirt.png^(mcl_core_grass_block_side_overlay.png^[multiply:#597d2a)",
			"default_dirt.png^(mcl_core_grass_block_side_overlay.png^[multiply:#597d2a)"
		) .. "^[resize:16x16",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack)
		return stack:get_name() == "mcl_crafting_table:crafting_table"
	end,
})

mcl_advancements.register_advancement("mcl:story/cobble", {
	parent = "mcl:story/root",
	display = {
		title		= S("Stone Age"),
		description	= S("Mine a stone with new pickaxe."),
		icon		= "default_cobble.png",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack)
		return core.get_item_group(stack:get_name(), "cobble") ~= 0
	end,
})


mcl_advancements.register_advancement("mcl:story/stone_pickaxe", {
	parent = "mcl:story/cobble",
	display = {
		title = S("Getting an Upgrade"),
		description = S("Craft a stone pickaxe using sticks and cobblestone."),
		icon = "default_tool_stonepick.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end,
	-- TODO: Use trackable
	-- TODO: should be obtain item not craft
	trigger = {
		type = "craft",
		item = "mcl_tools:pick_stone",
		target = 1
	},
})

mcl_advancements.register_advancement("mcl:story/iron_ingot", {
	parent = "mcl:story/stone_pickaxe",
	display = {
		title = S("Acquire Hardware"),
		description = S("Take an iron ingot from a furnace's output slot.\nHint: To smelt an iron ingot, put a fuel (like coal) and iron ore into a furnace."),
		icon = "default_steel_ingot.png",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function (_, stack) return stack:get_name() == "mcl_core:iron_ingot" end,
})

mcl_advancements.register_advancement("mcl:story/iron_armor", {
	parent = "mcl:story/iron_ingot",
	display = {
		title = S("Suit Up"),
		-- TODO: Description
		description = S("Protect yourself with some iron armor"),
		icon = "mcl_armor_inv_chestplate_iron.png",
		type = "task",
	},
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
		return false
	end
})

-- TODO: Not Today, Thank You
mcl_advancements.register_advancement("mcl:story/block_projectile", {
	parent = "mcl:story/iron_armor",
	display = {
		title		= S("Not Today, Thank You"),
		-- TODO: Description
		description	= S("Deflect a projectile with your shield"),
		icon		= "mcl_shield_48.png",
		type = "task",
	},
	subscribed = {"mcl:player_is_hurt"},
	on_trackable = function(_, details)
		core.debug(dump(details))
	end,
})

-- TODO: I don't think this works as the obtain_item trackable won't detect picking up lava in a bucket
mcl_advancements.register_advancement("mcl:story/lava_bucket", {
	parent = "mcl:story/iron_ingot",
	display = {
		title		= S("Hot Stuff"),
		description	= S("Put lava in a bucket."),
		icon		= "bucket_lava.png",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_buckets:bucket_lava" end,
})

mcl_advancements.register_advancement("mcl:story/obsidian", {
	parent = "mcl:story/lava_bucket",
	display = {
		title		= S("Ice Bucket Challenge"),
		description	= S("Obtain an obsidian block."),
		icon		= "default_obsidian.png",
		type = "task"
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_core:obsidian" end,
})

mcl_advancements.register_advancement("mcl:story/enter_nether", {
	parent = "mcl:story/obsidian",
	display = {
		title = S("We Need to Go Deeper"),
		description = S("Use obsidian and a fire starter to construct a Nether portal, then enter it"),
		icon = "mcl_fire_flint_and_steel.png",
		type = "task",
	},
	subscribed = {"mcl:change_dimension"},
	on_trackable = function(_, details) return details.to == "nether" end,
})


mcl_advancements.register_advancement("mcl:story/cure_zombie_villager", {
	parent = "mcl:story/enter_nether",
	display = {
		title = S("Zombie Doctor"),
		description = S("Use a golden apple on a zombie villager under the Weakness effect; the advancement is granted when the zombie villager converts into a villager."),
		icon = "mcl_core_apple_golden.png",
		type = "task",
	},
	subscribed = {"mcl:cure_zombie_villager"},
	on_trackable = function() return true end
})


-- TODO: If on the old mapgen, we can't detect when the player enters a stronghold
-- Because of this, we need to make the "enter end" advancement parent
-- "enter nether" instead of "enter stronhold"
local enter_end_parent = "mcl:story/enter_nether"
if mcl_levelgen.levelgen_enabled or mcl_levelgen.enable_ersatz then
	enter_end_parent = "mcl:story/enter_stronghold"
	mcl_advancements.register_advancement("mcl:story/enter_stronghold", {
		parent = "mcl:story/enter_nether",
		display = {
			title = S ("Eye Spy"),
			description = S ("Follow an Eye of Ender"),
			icon = "mcl_end_ender_eye.png",
			type = "task",
		},
		subscribed = {},
		on_trackable = function() return false end,
		-- TODO: Use trackable
		trigger = {
			type = "structure",
			structure = "mcl_levelgen:stronghold",
		},
	})
end

mcl_advancements.register_advancement("mcl:story/enter_end", {
	parent = enter_end_parent,
	display = {
		title = S("The End?"),
		description = S("Or the beginning?\nHint: Enter an end portal."),
		icon = "mcl_end_end_stone.png",
		type = "task",
	},
	subscribed = {"mcl:change_dimension"},
	on_trackable = function(_, details)
		return details.to == "end"
	end,
})

mcl_advancements.register_advancement("mcl:story/iron_pickaxe", {
	parent = "mcl:story/iron_ingot",
	display = {
		title = S("Isn't It Iron Pick"),
		description = S("Craft a iron pickaxe using sticks and iron."),
		icon = "default_tool_steelpick.png",
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end,
	-- TODO: Use trackable
	-- TODO: should be obtain item not craft
	trigger = {
		type = "craft",
		item = "mcl_tools:pick_iron",
		target = 1
	},
})

mcl_advancements.register_advancement("mcl:story/diamond", {
	parent = "mcl:story/iron_pickaxe",
	display = {
		title = S("DIAMONDS!"),
		description = S("Pick up a diamond from the floor."),
		icon = "mcl_core_diamond_ore.png",
		type = "task",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_core:diamond" end
})

mcl_advancements.register_advancement("mcl:story/diamond_armor", {
	parent = "mcl:story/diamond",
	display = {
		title = S("Cover Me with Diamonds"),
		-- TODO: Description
		description = S("DESCRIPTION IS TODO"),
		icon = "mcl_armor_inv_chestplate_diamond.png",
		type = "task",
	},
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
		return false
	end
})

mcl_advancements.register_advancement("mcl:story/enchant_item", {
	parent = "mcl:story/diamond",
	display = {
		title = S("Enchanter"),
		description = S("Enchant an item using an Enchantment Table."),
		icon = "mcl_enchanting_book_enchanted.png",
		type = "task",
	},
	subscribed = {"mcl:enchant_item"},
	on_trackable = function() return true end,
})

