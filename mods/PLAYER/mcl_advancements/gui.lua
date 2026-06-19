local S = core.get_translator(core.get_current_modname())

local function get_table_row(def, is_unlocked, depth)
	local display = def.display
	if not display then return nil end
	if display.hidden then return nil end
	local title = display.title
	local color = is_unlocked and "#FFD700" or "#FFFFFF"
	return {depth = depth, icon = core.formspec_escape(display.icon), color = color, title = core.formspec_escape(title)}
end

local function add_descendant_rows(advancement, depth, player, all_elements)
	local def = mcl_advancements.get_definition(advancement)
	local is_unlocked = mcl_advancements.is_unlocked(player, advancement)
	local listelement = get_table_row(def, is_unlocked, depth)
	if listelement == nil then
		-- This is either non-display or hidden, doniln't include it or any children
		return
	end
	table.insert(all_elements, listelement)
	for _, child in mcl_advancements.children_of(advancement) do
		core.debug(dump(child))
		add_descendant_rows(child, depth+1, player, all_elements)
	end
end


local function get_textlist_elements(root)
	local all_elements = {}
	add_descendant_rows(root, 0, all_elements)
	return all_elements
end

local function get_formspec(player)
	local all_listelements = {}
	for _, root in mcl_advancements.roots() do
		add_descendant_rows(root, 0, player, all_listelements)
	end

	local images = {}
	local cells = {}
	for i, row in ipairs(all_listelements) do
		table.insert(images, tostring(i) .. "=" .. row.icon)
		table.insert(cells, row.color)
		table.insert(cells, tostring(row.depth))
		table.insert(cells, tostring(i))
		table.insert(cells, row.title)
	end

	
	formspec = "size[11,10]"
	.. "style[*;font_size=*1]"
	.. "tablecolumns[color;tree;image,align=inline," .. table.concat(images, ",") .. ";text]"
	.. "tableoptions[opendepth=10000;background=#999999]"
	.. "table[0.2,0.2;6,9.6;all_advancements;" .. table.concat(cells, ",") .. ";]"

	--formspec = "size[8,8.6]textlist[4,0;3.8,8.6;advancements_list;"
	--.. table.concat(all_listelements, ",") .. ";]"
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
