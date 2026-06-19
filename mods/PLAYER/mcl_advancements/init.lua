mcl_advancements = {}

local shared = {}

local modpath = core.get_modpath(core.get_current_modname())
assert(loadfile(modpath .. "/engine.lua"))(shared)
dofile(modpath .. "/hud.lua")
dofile(modpath .. "/chat.lua")
dofile(modpath .. "/default_trackables.lua")
dofile(modpath .. "/vanilla/init.lua")

mcl_advancements.register_advancement("test", {
	subscribed = {"testtrigger"},
	on_trackable = function() return true end,
	display = {
		title = "Test Advancement",
		icon = "axolotl_bucket.png",
		type = "task",
		announce_to_chat = true,
		show_toast = true,
	},
})

mcl_advancements.register_advancement("test2", {
	subscribed = {"testtrigger"},
	on_trackable = function() return math.random(1, 10) < 2 end,
	display = {
		title = "Lucky Advancement",
		icon = "mcl_potions_effect_luck.png",
		type = "challenge",
		announce_to_chat = true,
		show_toast = true,
	},
})

core.register_chatcommand("at", {
    privs = {
        debug = true,
    },
    func = function(name)
	local player = core.get_player_by_name(name)
	if not player then return end
	mcl_advancements.clear_advancements(player)
	mcl_advancements.notify_trackable("testtrigger", player, nil)
	return true
    end,
})
core.register_chatcommand("am", {
    privs = {
        debug = true,
    },
    func = function(name)
	local player = core.get_player_by_name(name)
	if not player then return end
	for i=1,13 do
		mcl_advancements.clear_advancements(player)
		mcl_advancements.notify_trackable("testtrigger", player, nil)
	end
	return true
    end,
})

core.register_chatcommand("advclear", {
    privs = {
        debug = true,
    },
    func = function(name)
	local player = core.get_player_by_name(name)
	if not player then return end
	mcl_advancements.clear_advancements(player)
	return true
    end,
})


core.register_chatcommand("advgrant", {
    privs = {
        debug = true,
    },
    func = function(name, param)
	local player = core.get_player_by_name(name)
	if not player then return end
	if not mcl_advancements.get_definition(param) then
		return false, "Not an advancement: " .. param
	end
	mcl_advancements.force_unlock(player, param)
	return true
    end,
})
