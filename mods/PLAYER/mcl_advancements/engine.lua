---@class AdvancementDisplayDef
---@field icon string required
---@field description string required
---@field title string required
---@field type? "challenge"|"goal"|"task" default "task"
---@field show_toast? boolean default true
---@field announce_to_chat? boolean default true
---@field hidden? boolean default false

---@class AdvancementRewards
---@field experience? number
---@field func? fun(player: userdata, advancement_id: string)

-- FIXME: Unfortunately, luals typing doesn't seem to be powerful enough
-- to infer the type of on_trackable's state argument from the value of initial_state
-- (if AdvancementDef is written as a union of stateless and stateful AdvancementDef)
-- I'm leaving it like this for now but luals might support this in the future
-- In order to avoid "need check nil" warnings, advancement registrants must
-- currently annotate their on_trackable with `param state <expected type>`

---@generic State
---@class AdvancementDef
---@field parent string|nil
---@field display? AdvancementDisplayDef optional
---@field subscribed string[]
---@field initial_state? State
---@field on_trackable
---| fun(trackable: string, context: any, state: State, player: userdata): boolean, State
---| fun(trackable: string, context: any, state: nil, player: userdata): boolean
---@field rewards? AdvancementRewards

---@alias ProgressEntry {unlocked: boolean, state: any}

---@type table<userdata, table<string, ProgressEntry>>
local all_progress = {}

---@type table<string, AdvancementDef>
local registered_advancements = {}

---@type table<string, string[]>
local subscribers_by_trackable = {}

---@alias UnlockCallback fun(player: userdata, advancement_id: string, advancement_def: AdvancementDef)
---@type UnlockCallback[]
local registered_on_unlock = {}

-- Check that `def` is a valid advancement definition
-- and set any unspecified values to the defaults
local function check_and_populate_defaults(name, def)
	local function warn(message)
		core.log("warning", "[mcl_advancements] Error in definition of advancement '" .. name .. "': " .. message)
	end

	-- Check the `subscribed` field
	if type(def.subscribed) ~= "table" then
		warn("Definition's `subscribed` field should be an array of strings, got type " .. type(def.subscribed))
	else
		for _, trackable in ipairs(def.subscribed) do
			if type(trackable) ~= "string" then
				warn("Definition's `subscribed` field should only contain strings (trackable names), got element of type " .. type(trackable))
				break
			end
		end
	end

	if type(def.on_trackable) ~= "function" then
		warn("Definition's `on_trackable` field should be a function, got type " .. type(def.on_trackable))
	end

	-- Check initial_state field
	if def.initial_state ~= nil and not pcall(function () table.copy(def.initial_state) end) then
		warn("Definition's `initial_state` field should be copyable with `table.copy` if it is non-nil")
	end

	if def.parent ~= nil and type(def.parent) ~= "string" then
		-- TODO: Check for missing parents & circular refs after mods loaded
		warn("Definition's `on_trackable` field should be a string (parent advancement name) or nil, got type " .. type(def.parent))
	end

	if def.display ~= nil and type(def.display) ~= "table" then
		warn("Definition's `display` field should be an optional table, got type " .. type(def.display))
	elseif def.display ~= nil then
		local display = def.display
		if type(display.title) ~= "string" then
			warn("Definition's `display.title` field should be a string, got type " .. type(display.title))
		end

		if type(display.description) ~= "string" then
			warn("Definition's `display.description` field should be a string, got type " .. type(display.description))
		end

		if type(display.icon) ~= "string" then
			warn("Definition's `display.icon` field should be a texture string, got type " .. type(display.icon))
		end

		if display.type == nil then
			display.type = "task"
		elseif type(display.type) ~= "string" then
			warn("Definition's `display.type` field should be \"task\", \"goal\" or \"challenge\", got type " .. type(display.type))
		elseif display.type ~= "task" and display.type ~= "goal" and display.type ~= "challenge" then
			warn("Definition's `display.type` field should be \"task\", \"goal\" or \"challenge\", got " .. type(display.type))
		end

		if display.show_toast == nil then
			display.show_toast = true
		elseif type(display.show_toast) ~= "boolean" then
			warn("Definition's `display.show_toast` field should be an optional boolean, got type " .. type(display.show_toast))
		end

		if display.announce_to_chat == nil then
			display.announce_to_chat = true
		elseif type(display.announce_to_chat) ~= "boolean" then
			warn("Definition's `display.announce_to_chat` field should be an optional boolean, got type " .. type(display.announce_to_chat))
		end

		if display.hidden == nil then
			display.hidden = false
		elseif type(display.hidden) ~= "boolean" then
			warn("Definition's `display.hidden` field should be an optional boolean, got type " .. type(display.hidden))
		end
	end

	if def.rewards ~= nil and type(def.rewards) ~= "table" then
		warn("Definition's `rewards` field should be an optional table, got type " .. type(def.rewards))
	elseif def.rewards ~= nil then
		local rewards = def.rewards

		if rewards.experience and type(rewards.experience) ~= "number" then
			warn("Definition's `rewards.experience` field should be an optional number, got type " .. type(rewards.experience))
		end

		if rewards.func and type(rewards.func) ~= "function" then
			warn("Definition's `rewards.func` field should be an optional function, got type " .. type(rewards.func))
		end
	end
end

--- Register an advancement
--- For information about the advancement definition format, see API.md
---
---@param name string
---@param def AdvancementDef
function mcl_advancements.register_advancement(name, def)
	-- Add defaults
	check_and_populate_defaults(name, def)

	for _, subscribed_trackable in ipairs(def.subscribed) do
		local subscription_table = subscribers_by_trackable[subscribed_trackable] or {}
		table.insert(subscription_table, name)
		subscribers_by_trackable[subscribed_trackable] = subscription_table
	end
	registered_advancements[name] = def
end

local children_by_parent
local root_advancements
local roots_by_advancement

local function calculate_children()
	local parent_by_child = {}
	children_by_parent = {}
	root_advancements = {}
	roots_by_advancement = {}

	for name, def in pairs(registered_advancements) do
		local parent = def.parent

		if parent then
			parent_by_child[name] = parent

			local child_list = children_by_parent[parent]
			if not child_list then
				child_list = {}
				children_by_parent[parent] = child_list
			end
			table.insert(child_list, name)
		else
			table.insert(root_advancements, name)
			roots_by_advancement[name] = name
		end
	end

	for child, parent in pairs(parent_by_child) do
		-- Check that there were no circular references, and calculate roots for each advancement
		-- This doesn't add entries to `roots_by_advancement` for the root advancements themselves,
		-- but they already exist from above
		local ancestor = parent
		while true do
			if ancestor == child then
				error("Circular reference detected while loading advancement: " .. parent)
			end

			local next_ancestor = parent_by_child[ancestor]
			if next_ancestor == nil then
				-- ancestor is the root
				roots_by_advancement[child] = ancestor
				break
			end
			ancestor = next_ancestor
		end

		-- Check that there are no undefined parents
		-- These will show up as values in parent_by_child
		-- which don't have a parent themselves, but
		-- which aren't in roots
		if parent_by_child[parent] == nil and table.indexof(root_advancements, parent) == -1 then
			error("Undefined parent advancement: parent " .. parent .. " of advancement " .. child)
		end
	end
end

core.register_on_mods_loaded(function()
	calculate_children()
end)

--- Get an iterator over the child advancements of a given advancement
--- The iterator is like ipairs: it yields an index and the name of the child advancement
--- If the advancement is not registered, an empty iterator is returned
---
--- @param advancement string The name of the parent advancement
--- @return fun(): integer?, string?
function mcl_advancements.children_of(advancement)
	local children = children_by_parent[advancement]
	if not children then return function() end end
	local i = 0
	return function()
		i = i + 1
		if children[i] ~= nil then
			return i, children[i]
		end
	end
end

--- Get an iterator over all root advancements
--- The iterator is like ipairs: it yields an index and the name of the root advancement
---
--- @return fun(): integer?, string?
function mcl_advancements.roots()
	local i = 0
	return function()
		i = i + 1
		if root_advancements[i] ~= nil then
			return i, root_advancements[i]
		end
	end
end

--- Get the root advancement for a given advancement
--- Returns nil if the advancement doesn't exist
---
--- @param advancement string
--- @return string?
function mcl_advancements.get_root(advancement)
	return roots_by_advancement[advancement]
end

--- Register a callback to run whenever a player unlocks an advancement
--- The callback will receive three arguments:
--- 	- the ObjectRef of the player
--- 	- the id of the advancement unlocked
--- 	- the definition of the advancement unlocked
--- Its return value is not checked
---
---@param callback UnlockCallback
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

local function give_rewards(player, advancement_id, advancement_def)
	local rewards = advancement_def.rewards
	if not rewards then return end
	if rewards.experience then
		mcl_experience.throw_xp(player:get_pos(), rewards.experience)
	end

	if rewards.func then
		rewards.func(player, advancement_id)
	end
end

local function on_advancement_unlock(player, advancement_id, advancement_def)
	give_rewards(player, advancement_id, advancement_def)
	for _, callback in ipairs(registered_on_unlock) do
		callback(player, advancement_id, advancement_def)
	end
end

---@param trackable string
---@param advancement string
---@param player userdata
---@param context any
---@param player_progress table<string, ProgressEntry>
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

--- Notify mcl_advancements that a trackable event has occurred
--- This calls `on_trackable` for all subscribed advancements
--- The `context` argument should be of a type specific to the value
--- of `trackable`; that is to say, it should be of the same type as
--- any other calls of this function with the same value of `trackable`
---
---@param trackable string
---@param player userdata
---@param context any
function mcl_advancements.notify_trackable(trackable, player, context)
	if trackable ~= "mcl:tick" and trackable ~= "mcl:location" then
		core.debug(trackable)
	end
	assert(player and player.is_player and player:is_player())
	local player_progress = all_progress[player]

	local subscribers = subscribers_by_trackable[trackable]
	if subscribers == nil then return end
	for _, advancement in ipairs(subscribers) do
		update_advancement_on_trackable(trackable, advancement, player, context, player_progress)
	end
end

--- Clear all advancements for a player
---@param player userdata
function mcl_advancements.clear_advancements(player)
	all_progress[player] = {}
	save_player_progress(player)
end

--- Return the definition table for an advancement, or nil if
--- there is no such registered advancement
---@param advancement_id string
---@return AdvancementDef|nil
function mcl_advancements.get_definition(advancement_id)
	return registered_advancements[advancement_id]
end

--- Check if a player has unlocked a given advancement
--- Returns false if the advancement isn't registered,
--- or the player hasn't unlocked it, otherwise true
---@param player userdata
---@param advancement_id string
function mcl_advancements.is_unlocked(player, advancement_id)
	local advancement_progress = all_progress[player][advancement_id]
	return advancement_progress and advancement_progress.unlocked
end

--- Unlock an advancement for a player
--- Returns true if this advancement was not previously unlocked
---
---@param player userdata
---@param advancement_id string Must be a registered advancement
---@return boolean newly_unlocked
function mcl_advancements.force_unlock(player, advancement_id)
	local advancement_def = registered_advancements[advancement_id]
	local player_progress = all_progress[player]
	local advancement_progress = player_progress[advancement_id]
	if not advancement_progress then
		player_progress[advancement_id] = {
			unlocked = true,
			state = nil
		}
	else
		if advancement_progress.unlocked then return false end
		advancement_progress.unlocked = true
	end
	on_advancement_unlock(player, advancement_id, advancement_def)
	return true
end

--- Revoke an advancement from a given player
--- If they have not yet unlocked the advancement,
--- resets any progress made towards unlocking it.
---
--- @param player userdata
--- @param advancement_id string
function mcl_advancements.revoke(player, advancement_id)
	all_progress[player][advancement_id] = nil
end

core.register_on_joinplayer(load_player_progress)

