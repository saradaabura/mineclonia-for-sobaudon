local trackable_spec = {
	by_trackable = {}, -- table trackable name to list of subscribed advancements
	--advancements = {}, -- table advancement name to def table
}
mcl_achievements.trackable_spec = trackable_spec

function mcl_achievements.register_achievement(name, def)
	--trackable_spec.advancements[name] = def
	for _, subscribed_trackable in ipairs(def.subscribed) do
		local subscription_table = trackable_spec.by_trackable[subscribed_trackable] or {}
		table.insert(subscription_table, name)
		trackable_spec.by_trackable[subscribed_trackable] = subscription_table
		core.debug(subscribed_trackable)
	end

	awards.register_award(name, def)
end


local omnitrigger_def = {
	type = "custom",
	progress         = "@1/@2 foos",
	auto_description = { "Do a foo", "Foo @1 times" },

	on_register = function(self, def)
		print(def.name .. " was registered with foo trigger type")
	end,
}
function omnitrigger_def.notify(trackable_name, player, details)
	core.debug(dump(trackable_spec))
	assert(player and player.is_player and player:is_player())
	local player_name = player:get_player_name()
	-- This doesn't seem to be part of documented api, but it is exposed
	local data = awards.player(player_name)
	data["mcl_omnitrigger"] = data["mcl_omnitrigger"] or {}
	local data = data["mcl_omnitrigger"]

	local subscribers = trackable_spec.by_trackable[trackable_name]
	for _, advancement_name in ipairs(subscribers) do
		local advancement_def = awards.registered_awards[advancement_name]--mcl_achievements.advancements[advancement_name]
		local current_state = data[advancement_name]
		if current_state == nil and advancement_def.initial_state ~= nil then
			current_state = table.copy(advancement_def.initial_state)
		end

		local is_unlocked, new_state = advancement_def.on_trackable(trackable_name, player, details, current_state)
		data[advancement_name] = new_state
		if is_unlocked then
			awards.unlock(player_name, advancement_name)
		end
	end
end


awards.register_trigger("mcl_omnitrigger", omnitrigger_def)

mcl_achievements.notify_trackable = omnitrigger_def.notify
