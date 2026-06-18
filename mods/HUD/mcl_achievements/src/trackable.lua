local subscribers_by_trackable = {}
mcl_achievements.subscribers_by_trackabe = subscribers_by_trackable

local encountered_loading_error = false
core.register_on_mods_loaded(function()
	if encountered_loading_error then
		error("Errors encountered while registering achievements, see debug.txt for details")
	end
end)

function verify_achievement_definition(def)
	local function warn(message)
		core.log("warning", "Error in definition of achievement '" .. name .. "': " .. message)
	end

	-- Check subscribed field
	if def.subscribed == nil then
		warn("Definition is lacking a `subscribed` field, which should be a list of trackable names")
	elseif type(def.subscribed) ~= "table" then
		warn("Definition's `subscribed` field should be a list of strings, got type " .. type(def.subscribed))
	else
		for _, trackable in ipairs(def.subscribed) do
			if type(trackable) ~= "string" then
				warn("Definition's `subscribed` field should only contain strings (trackable names), got element of type " .. type(trackable))
				break
			end
		end
	end

	-- Check initial_state field
	if def.initial_state ~= nil and not pcall(function () table.copy(def.initial_state) end) then
		warn("Definition's `initial_state` field should be copyable with `table.copy` if it is non-nil")
	end
end

function mcl_achievements.register_achievement(name, def)
	-- Send warning if def is not of correct format
	verify_achievement_definition(def)

	--trackable_spec.advancements[name] = def
	for _, subscribed_trackable in ipairs(def.subscribed) do
		local subscription_table = subscribers_by_trackable[subscribed_trackable] or {}
		table.insert(subscription_table, name)
		subscribers_by_trackable[subscribed_trackable] = subscription_table
		core.debug(subscribed_trackable)
	end

	-- the next line does nothing, but technically adheres to the `awards` specification
	def.trigger = {type = "mcl_omnitrigger"}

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
	if trackable_name ~= "mcl:tick" and trackable_name ~= "mcl:location" then
		core.debug("Notify: " .. trackable_name)
	end
	assert(player and player.is_player and player:is_player())
	local player_name = player:get_player_name()
	-- This doesn't seem to be part of documented api, but it is exposed
	local data = awards.player(player_name)
	data["mcl_omnitrigger"] = data["mcl_omnitrigger"] or {}
	local data = data["mcl_omnitrigger"]

	local subscribers = subscribers_by_trackable[trackable_name]
	if subscribers == nil then return end
	for _, advancement_name in ipairs(subscribers) do
		local advancement_def = awards.registered_awards[advancement_name]--mcl_achievements.advancements[advancement_name]
		local current_state = data[advancement_name]
		if current_state == nil and advancement_def.initial_state ~= nil then
			current_state = table.copy(advancement_def.initial_state)
		end

		local is_unlocked, new_state = advancement_def.on_trackable(trackable_name, details, current_state, player)
		data[advancement_name] = new_state
		if is_unlocked then
			awards.unlock(player_name, advancement_name)
		end
	end
end


awards.register_trigger("mcl_omnitrigger", omnitrigger_def)

mcl_achievements.notify_trackable = omnitrigger_def.notify

