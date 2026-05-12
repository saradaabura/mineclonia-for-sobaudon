local S = core.get_translator(core.get_current_modname())

core.register_chatcommand("list", {
	description = S("Show who is logged on"),
	params = "",
	privs = {},
	func = function()
		local names = {}
		for player in mcl_util.connected_players() do
			table.insert(names, player:get_player_name())
		end
		if #names == 0 then
			return true, S("No players online.")
		end
		return true, table.concat(names, "\n")
	end,
})
