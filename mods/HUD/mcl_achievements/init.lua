-- Show achievements formspec when the button was pressed
core.register_on_player_receive_fields(function(player, _, fields)
	if fields.__mcl_achievements then
		local name = player:get_player_name()
		awards.show_to(name, name, nil, false)
	end
end)
