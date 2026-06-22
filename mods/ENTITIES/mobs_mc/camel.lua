local S = core.get_translator("mobs_mc")
local mob_class = mcl_mobs.mob_class

local camel = {
	description = S("Camel"),
	type = "animal",
	_spawn_category = "creature",
	runaway_view_range = 10.0,
	_runaway_player_view_range = 8.0,
	_runaway_monster_view_range = 4.0,
	runaway = true,
	attack_type = "melee",
	damage = 3,
	hp_min = 32,
	hp_max = 32,
	xp_min = 1,
	xp_max = 3,
	collisionbox = { -0.7, 0, -0.7, 0.7, 2.0, 0.7 },
	selectionbox = { -0.4, 0, -0.4, 0.4, 2.0, 0.4 },
	visual = "mesh",
	mesh = "mobs_mc_camel.b3d",
	visual_size = { x = 1.3, y = 1.3 },
	textures = { "mobs_mc_camel.png" },
	base_texture = { "mobs_mc_camel.png" },
	makes_footstep_sound = true,
	--ai movement speed
	movement_speed = 3,
	--controlled movement speed
	run_speed = 3.0,
	walk_speed = 1.6,
	idle_speed = 3,
	---
	view_range = 16,
	stepheight = 1.6,
	jump_height = 0,
	fear_height = 4,
	can_ride_boat = false,
	can_ride_cart = false,
	_csm_driving_enabled = true,
	steer_class = "controls",
	drops = {},
	follow = { "mcl_core:cactus" },
	sounds = {
		random = "mobs_mc_camel_random",
		damage = "mobs_mc_camel_death",
		death = "mobs_mc_camel_death",
		eat = "mobs_mc_animal_eat_generic",
		distance = 16,
	},
	animation = {
		sitdown_start = 100, sitdown_end = 110,
		sitdown2_start = 100, sitdown2_end = 110,
		sit_start = 110, sit_end = 120, sit_speed = 10,
		standup_start = 120, standup_end = 130, standup_speed = 10,
		stand_start = 1, stand_end = 40, stand_speed = 10,
		walk_start = 70, walk_end = 100, speed_normal = 15,
		run_start = 130, run_end = 146, speed_run = 900,
	},
	_food_items = {
		["mcl_core:cactus"] = {2.0, 20, 3, true},
	},
	_eats = true,
	_temper = 0,
	_max_temper = 120,
	follow_bonus = 1.25,
	follow_herd_bonus = 1.0,
	_saddle = "",
	--dash
	_dash_cooldown = 0,
	_dash_charge = 0,
	_dash_charging = false,
	_dash_active = false,
	_dash_timer = 0,
	_dash_speed = 0,
	--sit
	_is_sitting = false,
	_sit_timer = 0,
	_sit_to_stand = false,
	--rider transitions
	_rider_transition = nil,
	_rider_transition_timer = 0,
	_rider_transition_duration = 0,
}

local function lerp(a, b, t)
	if a then
		return {
			x = a.x + (b.x - a.x) * t,
			y = a.y + (b.y - a.y) * t,
			z = a.z + (b.z - a.z) * t,
		}
	end
end

function camel:apply_driver_input (velocity, self_pos, moveresult, dtime)
	mob_class.apply_driver_input (self, velocity, self_pos, moveresult, dtime)

	if self._is_sitting and self.driver and self._saddle ~= "" then
		return
	end

	if self._dash_cooldown > 0 then
		return
	end

	local ctrl = self.driver:get_player_control()

	if ctrl.jump then
		if moveresult.touching_ground or moveresult.standing_on_object == false then
			if not self._dash_charging then
				self._dash_charge = 0
				self._dash_charging = true
			end

			local charge = self._dash_charge
			self._dash_charge = charge + dtime
		end
	end
end

function camel:post_apply_driver_input (velocity, self_pos, moveresult, dtime)
	local ctrl = self.driver:get_player_control ()

	if not ctrl.jump and self._dash_charging then
		if self._dash_charge > 0.2 then
			local charge_time = self._dash_charge
			local mc_ticks = math.floor(charge_time * 20)
			local scale = math.min(mc_ticks / 24, 1)

			self._dash_cooldown = 3.0
			self._dash_active = true
			self._dash_timer = 0.3

			local dash_speed = 12 + (scale * 20)
			self._dash_speed = dash_speed
			local yaw = self.object:get_yaw ()

			local dir = {
				x = -math.sin(yaw),
				y = 0,
				z = math.cos(yaw),
			}
			local vel = self.object:get_velocity ()

			self.object:set_velocity ({
				x = dir.x * dash_speed,
				y = vel.y,
				z = dir.z * dash_speed,
			})
		end

		self._dash_charging = false
		self._dash_charge = 0
	end
end

local saddle_equip_sound = { name = "mcl_armor_equip_leather" }

function camel:equip_saddle (stack)
	if self._saddle ~= "" then return end

	self._saddle = stack:peek_item ():to_string ()
	self.base_texture = { "mobs_mc_camel_saddle.png" }
	self:set_textures(self.base_texture)
	self.tamed = true

	self.drops = {
		{ name = "mcl_mobitems:saddle", chance = 1, min = 1, max = 1 }
	}

	core.sound_play(saddle_equip_sound, {
		gain = 0.5, max_hear_distance = 8, pos = self.object:get_pos ()
	}, true)
end

function camel:should_drive ()
	return self._saddle ~= "" and mob_class.should_drive (self) and not self._is_sitting
end

function camel:init_attachment_position ()
	local vsize = self.object:get_properties().visual_size
	self.driver_attach_at_stand = {x = 0, y = 17.5, z = 2}
	self.driver_eye_offset_stand = {x = 0, y = 18, z = 7}
	self.driver_scale = {x = 1 / vsize.x, y = 1 / vsize.y}

	self.passenger_attach_at_stand = {x = 0, y = 17.5, z = -8}
	self.passenger_eye_offset_stand = {x = 0, y = 18, z = -5}
	self.passenger_scale = {x = 1 / vsize.x, y = 1 / vsize.y}


	self.driver_attach_at_sit = {x = 0, y = 6.5, z = 2}
	self.driver_eye_offset_sit = {x = 0, y = 4, z = 7}

	self.passenger_attach_at_sit = {x = 0, y = 6.5, z = -8}
	self.passenger_eye_offset_sit = {x = 0, y = 4, z = -5}
end

function camel:set_rider_positions ()
	if self.driver then
		local attach_at = self._is_sitting and self.driver_attach_at_sit or self.driver_attach_at_stand
		local eye_offset = self._is_sitting and self.driver_eye_offset_sit or self.driver_eye_offset_stand

		self.driver:set_attach (self.object, "", attach_at, {x=0,y=0,z=0})
		self.driver:set_eye_offset (eye_offset, {x=0,y=0,z=0})
	end

	if self.passenger then
		local attach_at = self._is_sitting and self.passenger_attach_at_sit or self.passenger_attach_at_stand
		local eye_offset = self._is_sitting and self.passenger_eye_offset_sit or self.passenger_eye_offset_stand

		self.passenger:set_attach (self.object, "", attach_at, {x=0,y=0,z=0})
		self.passenger:set_eye_offset (eye_offset, {x=0,y=0,z=0})
	end
end

function camel:update_rider_positions ()
	local transition = {
		--driver
		driver_start_attach = self._is_sitting and self.driver_attach_at_stand or self.driver_attach_at_sit,
		driver_end_attach = self._is_sitting and self.driver_attach_at_sit or self.driver_attach_at_stand,

		driver_start_eye = self._is_sitting and self.driver_eye_offset_stand or self.driver_eye_offset_sit,
		driver_end_eye = self._is_sitting and self.driver_eye_offset_sit or self.driver_eye_offset_stand,
		-- passenger
		passenger_start_attach = self._is_sitting and self.passenger_attach_at_stand or self.passenger_attach_at_sit,
		passenger_end_attach = self._is_sitting and self.passenger_attach_at_sit or self.passenger_attach_at_stand,

		passenger_start_eye = self._is_sitting and self.passenger_eye_offset_stand or self.passenger_eye_offset_sit,
		passenger_end_eye = self._is_sitting and self.passenger_eye_offset_sit or self.passenger_eye_offset_stand,
	}

	self._rider_transition = transition
	self._rider_transition_timer = 0
	self._rider_transition_duration = 0.9
end

local function attach_driver (self, clicker)
	mcl_title.set(clicker, "actionbar", {
		text = S("Sneak to dismount"),
		color = "white",
		stay = 60
	})
	self.driver = clicker
	local attach_at = self._is_sitting and self.driver_attach_at_sit or self.driver_attach_at_stand

	self:attach (clicker, attach_at)
	self:set_rider_positions ()

	if self._is_sitting and not self._sit_to_stand and self._saddle ~= "" then
		self._sit_to_stand = true
		self._sit_timer = 4 --wait some time and then stand up
	end
end

local function attach_passenger (self, clicker)
	mcl_title.set(clicker, "actionbar", {
		text = S("Sneak to dismount"),
		color = "white",
		stay = 60
	})
	local attach_at = self._is_sitting
		and self.passenger_attach_at_sit
		or self.passenger_attach_at_stand
	local eye_offset = self._is_sitting
		and self.passenger_eye_offset_sit
		or self.passenger_eye_offset_stand

	clicker:set_attach (self.object, "", attach_at, {x=0,y=0,z=0})
	clicker:set_eye_offset (eye_offset, {x=0,y=0,z=0})
	clicker:set_properties ({visual_size = self.passenger_scale})

	mcl_player.players[clicker].attached = true
	core.after (0.1, function ()
		local p = core.get_player_by_name (clicker:get_player_name())
		if p then mcl_player.player_set_animation (p, "sit_mount", 30) end
	end, clicker:get_player_name ())

	self.passenger = clicker
	self:set_rider_positions ()
end

function camel_detach_player (self, player)
	if not player then return end

	if player == self.driver then
		mcl_experience.update (self.driver)
		self:detach (player, {x=0,y=0,z=0})
		self.driver = nil
	elseif player == self.passenger then
		player:set_detach ()
		player:set_eye_offset ({x=0,y=0,z=0}, {x=0,y=0,z=0})
		player:set_properties ({visual_size = {x=1, y=1}})
		mcl_player.players[player].attached = false
		mcl_player.player_set_animation (player, "stand", 30)
		self.passenger = nil
	end
end

function camel:do_custom (dtime)
	--withheld a texture with saddle when a camel with saddle is breeding with a camel with(out) saddle
	if self.child then
		self.base_texture = {"mobs_mc_camel.png"}
		self:set_textures (self.base_texture)
	end

	--countdown the timer of sitting
	if self._is_sitting then
		self._sit_timer = self._sit_timer - dtime
		self.object:set_animation ({x = self.animation.sit_start, y = self.animation.sit_end}, 10)
		--camel doesn't follows you when you're holding a follow item
		self.following = nil
		self:cancel_navigation ()
		self:halt_in_tracks ()
	end

	--countdowns the cooldown of dash
	if self._dash_cooldown > 0 then
		self._dash_cooldown = math.max (0, self._dash_cooldown - dtime)
	end

	if self._rider_transition then
		self._rider_transition_timer = self._rider_transition_timer + dtime

		local t = math.min (self._rider_transition_timer / self._rider_transition_duration, 1)
		local rtr = self._rider_transition

		if self.driver then
			local attach_at = lerp (rtr.driver_start_attach, rtr.driver_end_attach, t)
			local eye_offset = lerp (rtr.driver_start_eye, rtr.driver_end_eye, t)

			self.driver:set_attach (self.object, "", attach_at, {x = 0, y = 0, z = 0})
			self.driver:set_eye_offset (eye_offset, {x = 0, y = 0, z = 0})
		end
		if self.passenger then
			local attach_at = lerp (rtr.passenger_start_attach, rtr.passenger_end_attach, t)
			local eye_offset = lerp (rtr.passenger_start_eye, rtr.passenger_end_eye, t)

			self.passenger:set_attach (self.object, "", attach_at, {x = 0, y = 0, z = 0})
			self.passenger:set_eye_offset (eye_offset, {x = 0, y = 0, z = 0})
		end

		if t >= 1 then
			self._rider_transition = nil
		end
	end

	if self._dash_active then
		self._dash_timer = self._dash_timer - dtime

		local yaw = self.object:get_yaw ()

		self.object:set_animation ({x=self.animation.run_start, y=self.animation.run_end}, self.animation.speed_run)

		self.object:set_velocity ({
			x = -math.sin(yaw) * self._dash_speed,
			y = self.object:get_velocity ().y,
			z = math.cos(yaw) * self._dash_speed,
		})

		if self._dash_timer <= 0 then
			self._dash_active = false
			self._dash_speed = nil
			self.object:set_animation ({x=self.animation.walk_start, y=self.animation.walk_end}, self.animation.speed_normal)
		end
	end

	if self.driver then
		local name = self.driver:get_player_name ()
		local player = core.get_player_by_name (name)

		mcl_experience.remove_hud (self.driver)

		--cancel sitting and stand up when a driver is on a saddled camel and the sit_to_stand timer is expired
		if self._is_sitting and self._sit_to_stand then
			if self._sit_timer <= 0 then
				self._is_sitting = false
				self._sit_to_stand = false
				self:update_rider_positions ()
				--normal selectionbox
				self.object:set_properties({selectionbox = { -0.4, 0, -0.4, 0.4, 2.0, 0.4 }})
				self.object:set_animation ({x = self.animation.standup_start, y = self.animation.standup_end}, self.animation.standup_speed, 0, false)
			end
		end

		if not player or player:get_hp () <= 0 then
			self.driver = nil
		end
		if self:should_drive () then
			local ctrl = self.driver:get_player_control ()
			self.movement_speed = ctrl.aux1 and self.run_speed or self.walk_speed
		else
			self.movement_speed = self.idle_speed
		end

		if self.driver:get_player_control().sneak then
			camel_detach_player (self, self.driver)
			return
		end
	else
		self.movement_speed = self.idle_speed
	end

	if self.passenger and self.passenger:get_player_control ().sneak then
		camel_detach_player (self, self.passenger)
	end

	if self.passenger then
		local name = self.passenger:get_player_name ()
		local player = core.get_player_by_name (name)

		if not player or player:get_hp () <= 0 then
			self.passenger = nil
		end
	end
end

function camel:on_die ()
	if self.driver then
		camel_detach_player (self, self.driver)
	end
	if self.passenger then
		cameldetach_player (self, self.passenger)
	end
end

function camel:on_rightclick (clicker)
	if not clicker or not clicker:is_player () then
		return
	end
	if clicker == self.driver or clicker == self.passenger then
		return
	end

	local item = clicker:get_wielded_item ()
	local item_name = item:get_name ()
	local creative = core.is_creative_enabled (clicker:get_player_name ())

	if item_name == "mcl_mobitems:saddle" and self._saddle == "" then
		self:equip_saddle (item)
		if not creative then
			item:take_item ()
			clicker:set_wielded_item (item)
		end
		return
	end

	if core.get_item_group (item_name, "shears") > 0 and self._saddle ~= "" and not self.driver and not self.passenger then
		self.base_texture = {"mobs_mc_camel.png"}
		self:set_textures (self.base_texture)
		self._saddle = ""
		self.drops = {}

		local pos = self.object:get_pos ()
		core.sound_play ("mcl_tools_shears_cut", {pos = pos}, true)
		core.sound_play ("mcl_armor_unequip_leather", {gain = 0.5, max_hear_distance = 8, pos = pos}, true)

		if not creative then
			core.add_item (pos, "mcl_mobitems:saddle")
			local wear = mcl_autogroup.get_wear (item_name, "shearsy")
			item:add_wear (wear)
			clicker:set_wielded_item (item)
		end
		return
	end

	local food = self._food_items[item_name]
	if food then
		local heal, age, temper, breed = unpack(food)
		local consume = false
		local maxhp = self.object:get_properties ().hp_max

		if heal and self.health < maxhp then
			self:heal_mob(heal, maxhp)
			consume = true
		end
		if self.child and age > 0 then
			self._mob_age = self._mob_age + age
			consume = true
		end
		if temper and not self.child and self._temper < self._max_temper then
			self._temper = math.min(self._temper + temper, self._max_temper)
			consume = true
		end
		if breed and not self.child and self:breed_interact() then
			consume = true
		end

		if consume then
			self:mob_sound ("eat", nil, true)
			if not creative then
				item:take_item ()
				clicker:set_wielded_item (item)
			end
		end
		return
	end

	self:init_attachment_position ()

	if not self.driver then
		if not self.child then
			attach_driver (self, clicker)
		end
	elseif not self.passenger then
		if not self.child then
			attach_passenger (self, clicker)
		end
	end
end

local scale_chance = mcl_mobs.scale_chance

local function camel_sit (self, self_pos, dtime)
	local base_chance = 2000
	if self._saddle ~= "" and (self.driver or self.passenger) then
		return false
	end

	if self._is_sitting then
		self:cancel_navigation ()
		self:halt_in_tracks ()

		if self._sit_timer <= 0 then
			self._is_sitting = false
			self.object:set_properties ({selectionbox = { -0.4, 0, -0.4, 0.4, 2.0, 0.4 }})
			self:update_rider_positions ()

			self.object:set_animation ({x = self.animation.standup_start, y = self.animation.standup_end}, standup_speed, 0, false)
			return false
		end
		return true
	elseif math.random (scale_chance (base_chance, dtime)) == 1 then
		self._is_sitting = true
		self._sit_timer = math.random (5, 20)
		self.object:set_properties ({selectionbox = { -0.4, 0, -0.4, 0.4, 1.0, 0.4 }})
		self:update_rider_positions ()
		return "_is_sitting"
	end
	return false
end

camel.ai_functions = {
	mob_class.check_attack,
	mob_class.check_frightened,
	mob_class.check_breeding,
	mob_class.check_following,
	camel_sit,
	mob_class.check_pace,
}

--registration
mcl_mobs.register_mob("mobs_mc:camel", camel)
mcl_mobs.register_egg("mobs_mc:camel", "Camel", "#b5844c", "#553722", 0)
