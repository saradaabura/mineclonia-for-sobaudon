local hud_bars = {}
local hud_levels = {}
local caches = {}

function mcl_mobs.remove_charge_bar(player)
	if hud_bars[player] then
		player:hud_remove(hud_bars[player])
		hud_bars[player] = nil
	end
	if hud_levels[player] then
		player:hud_remove(hud_levels[player])
		hud_levels[player] = nil
	end
end

function mcl_mobs.setup_charge_bar(player)
	if hud_bars[player] and hud_levels[player] then
		return
	end
	mcl_mobs.remove_charge_bar(player)

	hud_bars[player] = player:hud_add({
		type = "image",
		text = "mcl_mobs_charge_bar.png",
		position = {x = 0.5, y = 1},
		offset = {x = (-9 * 28) - 3, y = -80},
		scale = {x = 0.35, y = 0.375},
		alignment = {x = 1, y = 1},
		z_index = 11,
	})
end

function mcl_mobs.update_charge_bar(player, charge, cooldown)
	if not player or not player:is_player() then
		return
	end

	if not hud_bars[player] then
		mcl_mobs.setup_charge_bar(player)
	end

	if cooldown > 0 then
		player:hud_change(
			hud_bars[player],
			"text",
			"mcl_mobs_charge_bar_cooldown.png^[resize:40x1456^[transformR270")

	else
		local mc_ticks = math.floor(charge * 20)
		local percent = math.min(mc_ticks / 24, 1)

		local steps = 36
		local step_size = 1 / steps
		local discrete_percent = math.floor(percent / step_size) * step_size

		player:hud_change(
			hud_bars[player],
			"text",
			"(mcl_mobs_charge_bar_background.png^[lowpart:"
			.. math.floor(discrete_percent * 100)
			.. ":mcl_mobs_charge_bar.png)^[resize:40x1456^[transformR270"
		)
	end
end

-- callbacks

core.register_on_joinplayer(function(player)
	mcl_mobs.setup_charge_bar(player)
end)

core.register_on_leaveplayer(function(player)
    hud_bars[player] = nil
    hud_levels[player] = nil
    caches[player] = nil
end)
