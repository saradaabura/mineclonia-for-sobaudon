local S = core.get_translator(core.get_current_modname())

core.register_chatcommand("playsound", {
	params = S("<sound> <player>"),
	description = S("Play a sound for a player. Arguments: <sound>: internal sound name. <player>: exact online player name."),
	privs = { server = true },
	func = function(_, rawparams)
		local P = {}
		local i = 0
		for str in string.gmatch(rawparams, "([^ ]+)") do
			i = i + 1
			P[i] = str
		end
		if not P[1] or P[1] == "" then
			return false, S("Missing sound name (see /help playsound)")
		end
		if not P[2] or P[2] == "" then
			return false, S("Missing target player (see /help playsound)")
		end
		local params = {}
		if P[1] == tostring(P[1]) then
			params.name = P[1]
		else
			return false, S("Sound name is invalid!")
		end
		if P[2] == tostring(P[2]) and core.player_exists(P[2]) then
			params.target = P[2]
		else
			return false, S("Target is invalid!")
		end
		core.sound_play({ name = params.name }, { to_player = params.target }, true)
		return true, S("Played @1 for @2.", params.name, params.target)
	end,
})
