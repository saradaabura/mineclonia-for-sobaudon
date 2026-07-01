local F = core.formspec_escape
local H = core.hypertext_escape

local ADVANCEMENT_LIST_PREFIX = "advancement_list_"

-- Because inner and outer buttons should do the same thing,
-- they add another character after this prefix so they have different names
local TAB_BUTTON_PREFIX = "tab"

local function get_table_row(def, is_unlocked, depth)
	local display = def.display
	if not display then return nil end
	if display.hidden and not is_unlocked then return nil end
	local title = display.title
	local color = is_unlocked and "#FFD700" or "#FFFFFF"
	return {depth = depth, icon = core.formspec_escape(display.icon), color = color, title = core.formspec_escape(title)}
end

local function add_descendant_rows(advancement, depth, player, all_elements)
	local def = mcl_advancements.get_definition(advancement)
	local is_unlocked = mcl_advancements.is_unlocked(player, advancement)
	local listelement = get_table_row(def, is_unlocked, depth)
	if listelement == nil then
		-- This is either non-display or hidden, don't include it or any children
		return
	end
	table.insert(all_elements, listelement)
	for _, child in mcl_advancements.children_of(advancement) do
		add_descendant_rows(child, depth+1, player, all_elements)
	end
end

local function get_nth_advancement(advancement, player, n)
	local remaining_advancements = n
	local display = mcl_advancements.get_definition(advancement).display
	if not display
	or (display.hidden and not mcl_advancements.is_unlocked(player, advancement))
	then return nil, remaining_advancements end
	-- Subtract one for this advancement
	remaining_advancements = remaining_advancements - 1
	if remaining_advancements == 0 then return advancement end
	local adv
	for _, child in mcl_advancements.children_of(advancement) do
		adv, remaining_advancements = get_nth_advancement(child, player, remaining_advancements)
		if adv then return adv end
	end
	return nil, remaining_advancements
end

-- Unfortunately we can't have colons in the formspec button names
-- because when we try to style them it gets parsed as a state selector
local function escape_tab_name(advancement_name)
	return advancement_name:gsub(":", "#")
end

local function unescape_tab_name(escaped_name)
	return escaped_name:gsub("#", ":")
end

local function render_tabs(player, active_tab)
	local tabs_formspec = ""
	local x_offset = 0.2
	for _, root in mcl_advancements.roots() do
		if mcl_advancements.is_unlocked(player, root) then
			local tab_name = escape_tab_name(root)
			local bg_img = active_tab == root
			and "crafting_creative_active.png"
			or "crafting_creative_inactive.png"
			local icon = mcl_advancements.get_definition(root).display.icon
			tabs_formspec = tabs_formspec
			.. "style[" .. TAB_BUTTON_PREFIX .. "1" .. tab_name .. ";border=false;bgimg=;bgimg_pressed=]"
			.. "style[" .. TAB_BUTTON_PREFIX .. "2" .. tab_name .. ";border=false;bgimg=" .. bg_img
			.. ";bgimg_pressed=" .. bg_img .. "]"
			.. "button[" .. tostring(x_offset) .. ",-1.34;1.5,1.44;" .. TAB_BUTTON_PREFIX .. "2" .. tab_name .. ";]"
			.. "image_button[" .. tostring(x_offset+0.24) .. "," .. tostring(-1.09) .. ";1,1;" .. F(icon) .. ";" .. TAB_BUTTON_PREFIX .. "1" .. tab_name .. ";]"
			x_offset = x_offset + 1.6
		end
	end
	return tabs_formspec
end

-- Get the formspec string for the information about a specific advancement
-- Starts at origin of current container; size 5 x 8.35
local function render_advancement_info(player, advancement)
	local is_unlocked = mcl_advancements.is_unlocked(player, advancement)
	local display = mcl_advancements.get_definition(advancement).display
	local text_color = is_unlocked and "#03b403" or "#323232"
	return "image[1,0;3,3;" .. F(display.icon) .. "]"
	.. "hypertext[0,3;5,5.35;advinfo;"
		.. "<global color=" .. text_color .. ">"
		.. "<big><center>" .. F(H(display.title)) .. "</center></big>"
		.. "<center>" .. F(H(display.description)) .. "</center>"
	.. "]"
end

-- The values should already have been validated such that:
-- `root` is a root advancement unlocked by the player
-- `selected_advancement` is an advancement the root of which is `root`
-- and the advancement is not hidden from the player
local function get_formspec(player, root, selected_advancement)
	if not root then
		-- Nothing selected
		for _, root_adv in mcl_advancements.roots() do
			if mcl_advancements.is_unlocked(player, root_adv) then
				root = root_adv
				break
			end
		end
		if not root then
			-- empty
		end
	end
	-- Now we have verified that `root` is an unlocked root advancement or nil
	-- and `selected_advancement` is nil or an advancement under `root`

	local all_listelements = {}
	local images = {}
	local cells = {}
	if root then
		--[[for _, root in mcl_advancements.roots() do
			add_descendant_rows(root, 0, player, all_listelements)
		end]]
		add_descendant_rows(root, 0, player, all_listelements)

		for i, row in ipairs(all_listelements) do
			table.insert(images, tostring(i) .. "=" .. row.icon)
			table.insert(cells, row.color)
			table.insert(cells, tostring(row.depth))
			table.insert(cells, tostring(i))
			table.insert(cells, row.title)
		end
	end

	local formspec =
	"formspec_version[8]"
	.. "size[11.8,11.43]"
	.. "no_prepend[]" .. mcl_vars.gui_nonbg .. mcl_vars.gui_bg_color

	.. "background9[0,1.34;11.8,8.75;mcl_base_textures_background9.png;;7]"
	.. "container[0,1.34]"
	.. render_tabs(player, root)
	-- Only show list if a tab is selected
	.. (root and
	   "style[*;font_size=*1]"
	.. "tablecolumns[color;tree;image,align=inline," .. table.concat(images, ",") .. ";text]"
	.. "tableoptions[opendepth=10000;background=#999999]"
	.. "table[0.2,0.2;6,8.35;" .. ADVANCEMENT_LIST_PREFIX .. escape_tab_name(root) .. ";" .. table.concat(cells, ",") .. ";]"
	or "" )

	.. (selected_advancement and
	   "container[6.4,0.2]"
	.. render_advancement_info(player, selected_advancement)
	.. "container_end[]"
	or "")
	.. "container_end[]"

	return formspec
end

core.register_chatcommand("advshow", {
    privs = {
        debug = true,
    },
    func = function(name)
	local player = core.get_player_by_name(name)
	if not player then return end
	core.show_formspec(name, "adv", get_formspec(player))
	return true
    end,
})

core.register_on_player_receive_fields(function(player, formname, fields)
	if formname == "adv" then
		local selected_advancement, root
		for key, value in pairs(fields) do
			if key:sub(1, #ADVANCEMENT_LIST_PREFIX) == ADVANCEMENT_LIST_PREFIX then
				local listevent = core.explode_table_event(value)
				if not (listevent.type == "CHG" or listevent.type == "DCL") then return end
				root = unescape_tab_name(key:sub(#ADVANCEMENT_LIST_PREFIX+1))

				-- Ensures that client has passed valid unlocked root advancement name
				if not mcl_advancements.is_unlocked(player, root)
				or mcl_advancements.get_definition(root).parent ~= nil
				then return end

				-- Ensures that the player cannot select advancements which are hidden from them
				selected_advancement = get_nth_advancement(root, player, listevent.row)
				if not selected_advancement then return end
				break
			elseif key:sub(1, #TAB_BUTTON_PREFIX) == TAB_BUTTON_PREFIX then
				-- Inner and outer buttons put a different character after the prefix, which we ignore
				local tabname = key:sub(#TAB_BUTTON_PREFIX + 2)
				root = unescape_tab_name(tabname)
				-- Ensures that client has passed valid unlocked root advancement name
				if not mcl_advancements.is_unlocked(player, root)
				or mcl_advancements.get_definition(root).parent ~= nil
				then return end
				break
			end
		end
		if not root then return end
		core.show_formspec(player:get_player_name(), "adv", get_formspec(player, root, selected_advancement))
	end
end)
