local S = core.get_translator(core.get_current_modname())

-- TODO: Don't pop up on screen
mcl_advancements.register_advancement("mcl:end/root", {
	display = {
		-- TODO: Description etc
		title = S("The End?"),
		description = S("Or the beginning?\nHint: Enter an end portal."),
		icon = "mcl_end_end_stone.png",
		type = "task",
	},
	subscribed = {"mcl:change_dimension"},
	on_trackable = function(_, details)
		return details.to == "end" end,
})

-- TODO: Use trackables (combat)
mcl_advancements.register_advancement("mcl:end/kill_dragon", {
	parent = "mcl:end/root",
	display = {
		title = S("Free the End"),
		description = S("Kill the ender dragon. Good Luck!"),
		icon = "(spawn_egg.png^[multiply:#252525)^(spawn_egg_overlay.png^[multiply:#b313c9)", -- TODO: Dragon Head Icon
		type = "task",
	},
	subscribed = {},
	on_trackable = function() return false end
})

mcl_advancements.register_advancement("mcl:end/dragon_egg", {
	parent = "mcl:end/kill_dragon",
	display = {
		title = S("The Next Generation"),
		description = S("Hold the Dragon Egg.\nHint: Pick up the egg from the ground and have it in your inventory."),
		icon = "mcl_end_dragon_egg.png",
		type = "goal",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_end:dragon_egg" end
})

mcl_advancements.register_advancement("mcl:end/respawn_dragon", {
	parent = "mcl:end/kill_dragon",
	display = {
		title = S("The End... Again..."),
		description = S("Respawn the Ender Dragon."),
		icon = "mcl_end_crystal_item.png",
		type = "goal",
	},
	subscribed = {"mcl:summon_entity"},
	on_trackable = function(_, entity) return entity.name == "mobs_mc:enderdragon" end,
})

-- TODO: You Need a Mint

mcl_advancements.register_advancement("mcl:end/enter_end_gateway", {
	parent = "mcl:end/kill_dragon",
	display = {
		title = S("Remote Getaway"),
		-- TODO: Description etc
		description = S("Travel to the Outer End"),
		icon = "mcl_end_dragon_egg.png",
		type = "goal",
	},
	-- Currently implemented differently to MC via custom enter_gateway trackable
	subscribed = {"mcl:enter_gateway"},
	on_trackable = function() return true end
})

-- TODO: If new structures levelgen is not enabled, then we can't give an advancement
-- for entering a city. So all of the children of the city advancement must
-- use the parent "mcl:end/enter_end_gateway" instead

local end_city_parent = "mcl:end/enter_end_gateway"
if mcl_levelgen.levelgen_enabled or mcl_levelgen.enable_ersatz then
	end_city_parent = "mcl:end/enter_end_city"
	mcl_advancements.register_advancement("mcl:end/enter_end_city", {
		parent = "mcl:end/enter_end_gateway",
		display = {
			title = S ("The City at the End of the Game"),
			description = S ("Go on in, what could happen?"),
			icon = core.inventorycube ("mcl_end_purpur_block.png"),
			type = "task",
		},
		subscribed = {},
		on_trackable = function() return false end,
		-- TODO: Use trackable
		trigger = {
			type = "structure",
			structure = "mcl_end:end_city",
		},
	})
end

mcl_advancements.register_advancement("mcl:end/elytra", {
	parent = end_city_parent,
	display = {
		title = S("Sky's the Limit"),
		description = S("Find the elytra and prepare to fly above and beyond!"),
		icon = "mcl_armor_inv_elytra.png",
		type = "goal",
	},
	subscribed = {"mcl:obtain_item"},
	on_trackable = function(_, stack) return stack:get_name() == "mcl_armor:elytra" or stack:get_name() == "mcl_armor:elytra_enchanted" end
})

-- TODO: Great View From Up Here
