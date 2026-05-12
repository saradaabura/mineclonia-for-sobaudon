local S = core.get_translator(core.get_current_modname())

core.register_chatcommand("seed", {
	description = S("Displays the world seed"),
	params = "",
	privs = {},
	func = function()
		local seed = tostring(core.get_mapgen_setting("seed") or "")
		return true, S("Seed: [@1@2]", core.colorize(mcl_colors.GREEN, seed), "]")
	end,
})
