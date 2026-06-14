mcl_bubble_column = {}
local columns = {}
local positions_by_hash = {}
local particlespawners = {}

local DIR_UP = 1
local DIR_DOWN = -1

local PARTICLE_RATE = 10
local PARTICLES_INTERVAL = 3
local PARTICLE_VELOCITY = 1
local PARTICLES_PROTRUSION = 0.3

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

local function initialize_column_node(hash, pos, direction)
	columns[hash] = direction
	positions_by_hash[hash] = pos
	refresh_particlespawner(hash, pos, direction)
	local meta = core.get_meta(pos)
	meta:set_int("bubble", direction)
end

local function delete_column_node(hash, pos)
	columns[hash] = nil
	positions_by_hash[hash] = nil
	stop_particlespawner(hash)
	local meta = core.get_meta(pos)
	meta:set_string("bubble", "")
end

local function is_water_source(name)
	return name == "mcl_core:water_source" or name == "mclx_core:river_water_source"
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
end

local function remove_column(pos)
	local hash = core.hash_node_position(pos)
	while columns[hash] do
		delete_column_node(hash, pos)
		pos = vector.offset(pos, 0, 1, 0)
		hash = core.hash_node_position(pos)
	end
end

local function on_water_construct(pos)
	core.debug("water construct")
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

-- TODO: This is somewhat expensive, from profiling
-- it seems to take up around 1% of time when loading oceans
core.register_lbm({
	label = "Load bubble columns from node meta",
	name = "mcl_bubble_column:column",
	nodenames = {"mcl_core:water_source", "mclx_core:river_water_source"},
	run_at_every_load = true,
	action = function(pos)
		local direction = core.get_meta(pos):get_int("bubble")
		if direction ~= 0 then
			local hash = core.hash_node_position(pos)
			columns[hash] = direction
			positions_by_hash[hash] = pos
			refresh_particlespawner(hash, pos, direction)
		end
	end
})

local function is_bubble_column(pos)
	local pos = vector.round(pos)
	local hash = core.hash_node_position(pos)
	return columns[hash]
end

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


mcl_player.register_globalstep_slow(function(player)
	-- Check if head in bubble column to give air
	local head_nodename = mcl_player.players[player].nodes.head
	if head_nodename ~= "mcl_core:water_source"
	and head_nodename ~= "mclx_core:river_water_source"
	then return end
	local direction = is_bubble_column(vector.add(player:get_pos(), mcl_player.node_offsets.head))
	if not direction then return end

	-- Player is in a bubble column, should regenerate air
	core.debug("Regen air")
	-- FIXME: This is slightly too slow, should be +1.25
	-- because we are also drowning in the water
	player:set_breath(player:get_breath() + 1)
end)


local log_timer = 0
core.register_globalstep(function(dtime)
	log_timer = log_timer + dtime
	if log_timer > 1 then
		log_timer = 0
	end
end)
