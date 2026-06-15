mcl_bubble_column = {}
local columns = {}
local positions_by_hash = {}
local particlespawners = {}
local columns_by_block = nil

local DIR_UP = 1
local DIR_DOWN = 2

local PARTICLE_RATE = 10
local PARTICLES_INTERVAL = 3
local PARTICLE_VELOCITY = 1
local PARTICLES_PROTRUSION = 0.3

local storage = core.get_mod_storage()

local function save_mapblock_counts()
	core.debug(dump(columns_by_block))
	local json = core.serialize(columns_by_block)
	local compressed = core.compress(json, "zstd")
	storage:set_string("column_mapblocks", compressed)
end

local function load_mapblock_counts()
	columns_by_block = {}
	local compressed = storage:get_string("column_mapblocks")
	if compressed == "" then
		return
	end
	local json = core.decompress(compressed, "zstd")
	if not json then
		core.log("warning", "[mcl_bubble_column] Bubble column mapblocks data was invalid (invalid zstd) - will be overwritten")
		return
	end
	columns_by_block = core.deserialize(json, nil, true)
	if not columns_by_block then
		core.log("warning", "[mcl_bubble_column] Bubble column mapblocks data was invalid (invalid json) - will be overwritten")
		columns_by_block = {}
	end

	core.debug("Loaded counts")
	core.debug(dump(columns_by_block))
end
load_mapblock_counts()

local function add_particlespawner(pos, direction)
	local velocity
	if direction == DIR_UP then
		velocity = PARTICLE_VELOCITY
		y_spawn_max = -0.5 + PARTICLES_PROTRUSION
	else
		velocity = -PARTICLE_VELOCITY
		y_spawn_max = 0.5 + PARTICLES_PROTRUSION
	end
	local particlespawner = {
		time = PARTICLES_INTERVAL,
		amount = PARTICLES_INTERVAL * PARTICLE_RATE,
		pos = {
			min = vector.offset(pos, -0.5, y_spawn_max - 1, -0.5),
			max = vector.offset(pos, 0.5, y_spawn_max, 0.5),
		},
		vel = vector.new(0, velocity, 0),
		exptime = 1 / PARTICLE_VELOCITY,
		size = {
			max = 2.8,
			min = 1.8,
		},
		texture = "mcl_bubble_column_bubble.png",
	}
	return core.add_particlespawner (particlespawner)
end

local function stop_particlespawner(hash)
	local old_particlespawner = particlespawners[hash]
	if old_particlespawner then
		core.delete_particlespawner(old_particlespawner)
	end
end

local function refresh_particlespawner(hash, pos, direction)
	stop_particlespawner(hash)
	particlespawners[hash] = add_particlespawner(pos, direction)
end

local function get_mapblock_hash(pos)
	return core.hash_node_position(pos:divide(16):floor():multiply(16))
end

local function initialize_column_node(hash, pos, direction)
	columns[hash] = direction
	positions_by_hash[hash] = pos
	refresh_particlespawner(hash, pos, direction)
	local node = core.get_node(pos)
	node.param2 = direction
	core.swap_node(pos, node)
	local mapblock_hash = get_mapblock_hash(pos)
	local num_columns = columns_by_block[mapblock_hash] or 0
	columns_by_block[mapblock_hash] = num_columns + 1
end

local function delete_column_node(hash, pos)
	columns[hash] = nil
	positions_by_hash[hash] = nil
	stop_particlespawner(hash)
	local node = core.get_node(pos)
	node.param2 = 0
	core.swap_node(pos, node)
	local blockhash = get_mapblock_hash(pos)
	local num_columns = columns_by_block[blockhash]
	assert(num_columns and num_columns >= 0) -- TODO: could this go wrong?
	if num_columns == 1 then
		columns_by_block[blockhash] = nil
	else
		columns_by_block[blockhash] = num_columns - 1
	end
end

local function is_water_source(name)
	return name == "mcl_core:water_source" or name == "mclx_core:river_water_source"
end

local function maybe_wrap(original, injected)
	if original then
		return function(pos)
			injected(pos)
			original(pos)
		end
	else
		return injected
	end
end

local function inject_construct_destruct(name, construct, destruct)
	local def = core.registered_nodes[name]
	local new_construct = maybe_wrap(def.on_construct, construct)
	local new_destruct = maybe_wrap(def.on_destruct, destruct)
	core.override_item(name, {
		on_construct = new_construct,
		after_destruct = new_destruct
	})
end

local function create_column(pos, direction)
	local hash = core.hash_node_position(pos)
	-- If there is already a column here, do nothing
	if columns[hash] == direction then return end

	while is_water_source(core.get_node(pos).name) do
		local hash = core.hash_node_position(pos)
		initialize_column_node(hash, pos, direction)
		pos = vector.offset(pos, 0, 1, 0)
	end
	save_mapblock_counts()
end

local function remove_column(pos)
	local hash = core.hash_node_position(pos)
	while columns[hash] do
		delete_column_node(hash, pos)
		pos = vector.offset(pos, 0, 1, 0)
		hash = core.hash_node_position(pos)
	end
	save_mapblock_counts()
end

inject_construct_destruct(
	"mcl_nether:magma",
	function(pos)
		create_column(vector.offset(pos, 0, 1, 0), DIR_DOWN)
	end,
	function(pos)
		remove_column(vector.offset(pos, 0, 1, 0))
	end
)

inject_construct_destruct(
	"mcl_nether:soul_sand",
	function(pos)
		create_column(vector.offset(pos, 0, 1, 0), DIR_UP)
	end,
	function(pos)
		remove_column(vector.offset(pos, 0, 1, 0))
	end
)

local function on_water_construct(pos)
	-- If the position below is a column, copy it
	local below_pos = vector.offset(pos, 0, -1, 0)
	local below_nodename = core.get_node(below_pos).name
	if below_nodename == "mcl_nether:magma" then
		create_column(pos, DIR_DOWN)
	elseif below_nodename == "mcl_nether:soul_sand" then
		create_column(pos, DIR_UP)
	else
		local below_hash = core.hash_node_position(below_pos)
		local below_direction = columns[below_hash]
		if below_direction then
			create_column(pos, below_direction)
		end
	end
end

local function on_water_destruct(pos)
	local hash = core.hash_node_position(pos)
	if columns[hash] then
		delete_column_node(hash, pos)
		remove_column(vector.offset(pos, 0, 1, 0))
	end
end

inject_construct_destruct(
	"mcl_core:water_source",
	on_water_construct,
	on_water_destruct
)

inject_construct_destruct(
	"mclx_core:river_water_source",
	on_water_construct,
	on_water_destruct
)

core.register_lbm({
	label = "Load bubble columns from param2",
	name = "mcl_bubble_column:column",
	nodenames = {"mcl_core:water_source", "mclx_core:river_water_source"},
	run_at_every_load = true,
	bulk_action = function(pos_list)
		local minpos = pos_list[1]:divide(16):floor():multiply(16)
		local blockhash = core.hash_node_position(minpos)
		if not columns_by_block[blockhash] then return end
		local maxpos = minpos:add(15)
		local vmanip = VoxelManip(minpos, maxpos)

		local found_columns = 0
		for _, pos in ipairs(pos_list) do
			local direction = vmanip:get_node_at(pos).param2
			if direction ~= 0 then
				-- There is a bubble column
				local hash = core.hash_node_position(pos)
				columns[hash] = direction
				positions_by_hash[hash] = pos
				refresh_particlespawner(hash, pos, direction)
				found_columns = found_columns + 1
			end
		end
		if found_columns == 0 then
			columns_by_block[blockhash] = nil
		else
			columns_by_block[blockhash] = found_columns
		end
		save_mapblock_counts()
	end
})

local function is_bubble_column(pos)
	local pos = vector.round(pos)
	local hash = core.hash_node_position(pos)
	return columns[hash]
end
mcl_bubble_column.is_bubble_column = is_bubble_column

-- Create bubble particles at column positions
-- TODO: Make particles good
-- TODO: Maybe change the particlespawner on initialize so it finishes when this is next called?
local time_since_particles = 0
core.register_globalstep(function(dtime)
	time_since_particles = time_since_particles + dtime
	if time_since_particles > PARTICLES_INTERVAL then
		time_since_particles = 0
		for hash, direction in pairs(columns) do
			local pos = positions_by_hash[hash]
			refresh_particlespawner(hash, pos, direction)
		end
	end
end)

local collisionbox_cache = {}
function get_collisionbox(obj)
	local cache = collisionbox_cache[obj]
	if cache then
		return cache[1], cache[2]
	else
		local box = obj:get_properties().collisionbox
		local minp, maxp = vector.new(box[1], box[2], box[3]), vector.new(box[4], box[5], box[6])
		collisionbox_cache[obj] = {minp, maxp}
		return minp, maxp
	end
end

function get_touching_nodes(obj, nodenames, storage)
	local pos = obj:get_pos()
	local minp, maxp = mcl_burning.get_collisionbox(obj, true, storage)
	local nodes = core.find_nodes_in_area(vector.add(pos, minp), vector.add(pos, maxp), nodenames)
	return nodes
end

function get_bubble_column_collisions(obj)
	local touching_up = false
	local touching_down = false

	local minp, maxp = get_collisionbox(obj)
	local pos = obj:get_pos()
	minp = vector.round(vector.add(pos, minp))
	maxp = vector.round(vector.add(pos, maxp))
	for x = minp.x, maxp.x do
		for y = minp.y, maxp.y do
			for z = minp.z, maxp.z do
				local pos = vector.new(x, y, z)
				local hash = core.hash_node_position(pos)
				local direction = columns[hash]
				if direction == DIR_UP then
					touching_up = true
				elseif direction == DIR_DOWN then
					touching_down = true
				end
			end
		end
	end
	return touching_up, touching_down
end

core.register_globalstep(function(dtime)
	for _, player in ipairs(core.get_connected_players()) do
		-- Are they touching any bubble column?
		local touching_up, touching_down = get_bubble_column_collisions(player)

		local current_y_vel = player:get_velocity().y
		-- If the player's velocity hasn't updated yet, don't try to add more velocity

		if touching_up and touching_down then
			-- Maybe just allow the player to swim?
		elseif touching_up then
			local add_vel = math.min(2.6, math.max(0, 13.6 - current_y_vel))
			player:add_velocity(vector.new(0, add_vel, 0))
		elseif touching_down then
			local add_vel = math.min(0, math.max(-1, -6 - current_y_vel))
			player:add_velocity(vector.new(0, add_vel, 0))
		end
	end
end)

mcl_player.register_globalstep_slow(function(player)
	-- Check if head in bubble column to give air
	local head_nodename = mcl_player.players[player].nodes.head
	if head_nodename ~= "mcl_core:water_source"
	and head_nodename ~= "mclx_core:river_water_source"
	then return end
	local direction = is_bubble_column(vector.add(player:get_pos(), mcl_player.node_offsets.head))
	if not direction then return end

	-- Player is in a bubble column, should regenerate air
	-- FIXME: This is slightly too slow, should be +1.25
	-- because we are also drowning in the water
	player:set_breath(player:get_breath() + 1)
end)


-- To test with a singlenode world
core.register_alias("mapgen_singlenode", "mcl_core:water_source")
