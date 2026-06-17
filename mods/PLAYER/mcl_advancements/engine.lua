-- Advancement progress table:
-- {
-- 	unlocked: boolean
--	state: anything
-- }
local all_progress = {}

local registered_advancements = {}
local subscribers_by_trackable = {}
local registered_on_unlock = {}

function mcl_advancements.register_advancement(name, def)
	for _, subscribed_trackable in ipairs(def.subscribed) do
		local subscription_table = subscribers_by_trackable[subscribed_trackable] or {}
		table.insert(subscription_table, name)
		subscribers_by_trackable[subscribed_trackable] = subscription_table
	end

	registered_advancements[name] = def
end

function mcl_advancements.register_on_unlock(callback)
	table.insert(registered_on_unlock, callback)
end

local function save_player_progress(player)
	local progress = all_progress[player]
	local meta = player:get_meta()
	local serialized = core.serialize(progress)
	meta:set_string("mcl_advancements:progress", serialized)
end

local function load_player_progress(player)
	local meta = player:get_meta()
	local serialized = meta:get_string("mcl_advancements:progress")
	if serialized == "" then
		all_progress[player] = {}
		return
	end
	local progress = core.deserialize(serialized, true)
	if not progress then
		progress = {}
		core.log("warning", "[mcl_advancements] Found invalid progress data in player meta")
	end
	all_progress[player] = progress
end

local function on_advancement_unlock(player, advancement_id, advancement_def)
	for _, callback in ipairs(registered_on_unlock) do
		callback(player, advancement_id, advancement_def)
	end
end

local function update_advancement_on_trackable(trackable, advancement, player, context, player_progress)
	local current_progress = player_progress[advancement]
	local advancement_def = registered_advancements[advancement]
	if current_progress then
		if current_progress.unlocked then return end
	else
		current_progress = {
			unlocked = false,
			state = table.copy(advancement_def.initial_state)
		}
		player_progress[advancement] = current_progress
	end

	local is_unlocked, new_state = advancement_def.on_trackable(trackable, context, current_progress.state, player)
	current_progress.state = new_state
	if is_unlocked then
		current_progress.unlocked = true
		on_advancement_unlock(player, advancement, advancement_def)
		-- TODO: Should we clear the state?
	end
	save_player_progress(player)

end

function mcl_advancements.notify_trackable(trackable, player, context)
	assert(player and player.is_player and player:is_player())
	local player_progress = all_progress[player]

	local subscribers = subscribers_by_trackable[trackable]
	if subscribers == nil then return end
	for _, advancement in ipairs(subscribers) do
		update_advancement_on_trackable(trackable, advancement, player, context, player_progress)
	end
end

function mcl_advancements.clear_advancements(player)
	all_progress[player] = {}
	save_player_progress(player)
end

core.register_on_joinplayer(load_player_progress)

