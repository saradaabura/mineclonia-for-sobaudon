local announce_advancements = core.settings:get_bool("mcl_showAdvancementMessages", true)
local S = core.get_translator(core.get_current_modname())

local function announce_advancement_to_chat(player, advancement_id, advancement_def)
	local display = advancement_def.display
	if not display or not display.announce_to_chat then return end
	local title = display.title
	local name = player:get_player_name()

	local text
	local adv_type = display.type
	if adv_type == "challenge" then
		text = S("@1 has completed the challenge @2", name, core.colorize(mcl_colors.DARK_PURPLE, "[" .. title .. "]"))
	elseif adv_type == "goal" then
		text = S("@1 has reached the goal @2", name, core.colorize(mcl_colors.GREEN, "[" .. title .. "]"))
	else
		text = S("@1 has made the advancement @2", name, core.colorize(mcl_colors.GREEN, "[" .. title .. "]"))
	end
	core.chat_send_all(text)
end

if announce_advancements then
	mcl_advancements.register_on_unlock(announce_advancement_to_chat)
end

