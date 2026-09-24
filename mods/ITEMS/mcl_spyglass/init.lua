local S = core.get_translator(core.get_current_modname())

local function try_use_start(itemstack, player)
	if mcl_serverplayer.is_csm_at_least(player, 0) then return end
	mcl_player.start_prolonged_use(player, itemstack:get_name())
end

---@class SpyglassProlongedContext
---@field hudid number?

---@param context SpyglassProlongedContext
---@return any _
---@return SpyglassProlongedContext
local function prolonged_use_step(player, _, _, _, context)
	if not context then context = {} end
	if not context.hudid then
		playerphysics.set_absolute_fov(player, 8)
		context.hudid = player:hud_add({
			type = "image",
			position = {x = 0.5, y = 0.5},
			scale = {x = -100, y = -100},
			text = "mcl_spyglass_scope.png",
		})
		player:hud_set_flags({wielditem = false})
	end
	return nil, context
end

---@param context SpyglassProlongedContext
local function prolonged_use_finish(player, _, _, _, context)
	player:hud_set_flags({wielditem = true})
	player:hud_remove(context.hudid)
	playerphysics.set_absolute_fov(player, 0)
end

core.register_tool("mcl_spyglass:spyglass", {
	description = S("Spyglass"),
	_doc_items_longdesc = S("A spyglass is an item that can be used for zooming in on specific locations."),
	inventory_image = "mcl_spyglass.png",
	groups = {tool = 1},
	stack_max = 1,
	_mcl_toollike_wield = true,
	touch_interaction = "short_dig_long_place",
	on_place = function(itemstack, player, pointed_thing)
		local rc = mcl_util.call_on_rightclick(itemstack, player, pointed_thing)
		if rc then return rc end

		return try_use_start(itemstack, player)
	end,
	on_secondary_use = function(itemstack, player)
		local new_wield = try_use_start(itemstack, player)
		if new_wield then
			player:set_wielded_item(new_wield, true)
		end
	end,
	_mcl_on_prolonged_use_step = prolonged_use_step,
	_mcl_on_prolonged_use_finish = prolonged_use_finish,
})

core.register_craft({
	output = "mcl_spyglass:spyglass",
	recipe = {
		{"mcl_amethyst:amethyst_shard"},
		{"mcl_copper:copper_ingot"},
		{"mcl_copper:copper_ingot"},
	}
})
