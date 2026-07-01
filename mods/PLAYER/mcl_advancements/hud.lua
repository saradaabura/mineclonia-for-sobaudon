local animated_toasters = core.settings:get_bool("mcl_advancements_animated_toaster", true)

local S = core.get_translator(core.get_current_modname())

-- DUPLICATED IN MCL_LOCALPLAYER

local toaster_class = {}
local toaster_meta = {__index = toaster_class}

function toaster_class:new(is_animated)
	local o = {
		queue = {},
		active = {},
		size = 0,
		is_animated = is_animated
	}
	setmetatable(o, toaster_meta)
	return o
end

function toaster_class:enqueue(details)
	table.insert(self.queue, details)
	self.size = self.size + 1
end

local TOASTER_SLOTS = 5
local TOASTER_MARGIN = 50
local NOTIF_WIDTH = 512
local NOTIF_SPACING = 10
local NOTIF_HEIGHT = 128
local NOTIF_PADDING = 30
local ICON_SIDELEN = 96

local function create_hud_notification(player, index, details)
	local zero_index = index - 1
	local base_y = TOASTER_MARGIN + zero_index * (NOTIF_HEIGHT + NOTIF_SPACING)
	local base_x = -(TOASTER_MARGIN + NOTIF_WIDTH)
	local bg_offset = {x = base_x, y = base_y}
	local icon_offset = {x = base_x + NOTIF_HEIGHT / 2, y = base_y + NOTIF_HEIGHT / 2}
	local icon_scale = (NOTIF_HEIGHT - 2 * NOTIF_PADDING) / ICON_SIDELEN
	local text_scale = 2

	local line1_offset = {x = base_x + NOTIF_HEIGHT, y = base_y + NOTIF_HEIGHT / 2}
	local line2_offset = {x = base_x + NOTIF_HEIGHT, y = base_y + NOTIF_HEIGHT / 2}
	local bg_id = player:hud_add({
		type = "image",
		name = "award_bg",
		scale = {x = 1, y = 1},
		text = "awards_bg_default.png",
		position = {x = 1, y = 0},
		offset = bg_offset,
		alignment = {x = 1, y = 1},
		z_index = 101,
	})
	local icon_id = player:hud_add({
		type = "image",
		name = "award_icon",
		scale = { x = icon_scale, y = icon_scale },
		text = details.icon .. "^[resize:" .. tostring(ICON_SIDELEN) .. "x" .. tostring(ICON_SIDELEN),
		position = {x = 1, y = 0},
		offset = icon_offset,
		alignment = {x = 0, y = 0},
		z_index = 102,
	})
	local line1_id = player:hud_add({
		type = "text",
		text = details.title,
		number = 0xFFFFFF,
		style = 0b001,
		name = "award_text",
		position = {x = 1, y = 0},
		offset = line1_offset,
		alignment = {x = 1, y = -1},
		size = { x = text_scale },
		z_index = 103,
	})
	local line2_id = player:hud_add({
		type = "text",
		text = details.subtitle,
		number = 0xFFFFFF,
		style = 0b000,
		name = "award_text",
		position = {x = 1, y = 0},
		offset = line2_offset,
		alignment = {x = 1, y = 1},
		size = { x = text_scale },
		z_index = 103,
	})
	return {[bg_id] = bg_offset, [icon_id] = icon_offset, [line1_id] = line1_offset, [line2_id] = line2_offset}
end


local function get_offset_by_time(t)
	local proportion
	if t < 1 then
		proportion = (1-t)
	elseif t < 2 then
		proportion = 0
	else
		proportion = t-2
	end
	return (NOTIF_WIDTH + TOASTER_MARGIN) * proportion
end


local function set_animated_position(player, initial_offsets, time)
	local new_offset = get_offset_by_time(time)
	for id, offset in pairs(initial_offsets) do
		local element_offset = {x = offset.x + new_offset, y = offset.y}
		player:hud_change(id, "offset", element_offset)
	end
end

function toaster_class:update(player, dtime)
	if self.size == 0 then return end
	local active = self.active
	local queue = self.queue
	for slot = 1, TOASTER_SLOTS do
		local slotinfo = active[slot]
		if slotinfo then
			slotinfo.time = slotinfo.time + dtime
			if slotinfo.time > 3 then
				for id, _ in pairs(slotinfo.initial_offsets) do
					player:hud_remove(id)
				end
				active[slot] = nil
				self.size = self.size - 1
			elseif self.is_animated then
				set_animated_position(player, slotinfo.initial_offsets, slotinfo.time)
			end
		else
			-- Pop a queued notification
			if queue[1] then
				local initial_offsets = create_hud_notification(player, slot, queue[1])
				active[slot] = {
					time = 0,
					initial_offsets = initial_offsets
				}
				local playername = player:get_player_name()
				core.sound_play("awards_ui_toast_in", {to_player=playername})
				if queue[1].sound then
					core.sound_play(queue[1].sound, {to_player=playername})
				end
				if self.is_animated then
					set_animated_position(player, initial_offsets, 0)
				end
				table.remove(queue, 1)
			end
		end
	end
end

local function show_advancement_toast(toaster, details)
	local notification_title
	local sound
	local type = details.type
	if type == "challenge" then
		notification_title = core.colorize("#fc86fc", S("Challenge Complete!"))
		sound = "awards_challenge_complete"
	elseif type == "goal" then
		notification_title = core.colorize("#ffff00", S("Goal Reached!"))
	else -- task
		notification_title = core.colorize("#ffff00", S("Advancement Made!"))
	end
	toaster:enqueue({
		icon = details.icon,
		title = notification_title,
		subtitle = details.title,
		sound = sound,
	})
end

-- END DUPLICATED IN MCL_LOCALPLAYER

local toasters = {}

local function uses_csm_advancements(player)
	return mcl_serverplayer.is_csm_at_least(player, 15)
end

local function ensure_toaster(player)
	if uses_csm_advancements(player) then return end
	toasters[player] = toaster_class:new(animated_toasters)
end

local function on_unlock(player, advancement_id, advancement_def)
	local display = advancement_def.display
	if not display or not display.show_toast then return end
	if uses_csm_advancements(player) then
		core.debug("Sending CSM adv")
		mcl_serverplayer.send_advancement_notify(player, {
			icon = display.icon,
			title = display.title,
			type = display.type,
		})
	else
		core.debug("Sending server adv")
		show_advancement_toast(toasters[player], display)
	end
end


local function enable_toasts()
	core.register_on_joinplayer(function(player)
		ensure_toaster(player)
	end)

	core.register_on_leaveplayer(function(player)
		toasters[player] = nil
	end)

	core.register_globalstep(function(dtime)
		for player, toaster in pairs(toasters) do
			toaster:update(player, dtime)
		end
	end)

	mcl_advancements.register_on_unlock(on_unlock)
end

enable_toasts()

core.register_chatcommand("notif", {
    privs = {
        debug = true,
    },
    func = function(name)
	local player = core.get_player_by_name(name)
	if not player then return end
	toasters[player]:enqueue({
		icon = "axolotl_bucket.png",
		title = "Test",
		subtitle = "Subtitle"
	})
	return true
    end,
})
