# mcl_player
## Inventory formspecs.

### mcl_player.set_inventory_formspec (player, formspec, priority)
Set PLAYER's formspec at the priority level PRIORITY to FORMSPEC or
nil.  Formspecs of higher priorities will be displayed over those of
lower ones.

## Globalsteps

`mcl_player.register_globalstep(function(player, dtime))`
Functions registered this way will be run on every globalstep for each player.

`mcl_player.register_globalstep_slow(function(player, dtime))`
Functions registered this way will be run every 0.5 seconds for each player.

## Animations
The player API can register player models and update the player's appearence.

`mcl_player.player_register_model(name, def)`

 * Register a new model to be used by players.
 * name: model filename such as "character.x", "foo.b3d", etc.
 * def: See [#Model definition]

`mcl_player.registered_player_models[name]`

 * Get a model's definition
 * see [#Model definition]

`mcl_player.player_set_model(player, model_name)`

 * Change a player's model
 * `player`: PlayerRef
 * `model_name`: model registered with player_register_model()

`mcl_player.player_set_animation(player, anim_name [, speed])`

 * Applies an animation to a player
 * anim_name: name of the animation.
 * speed: frames per second. If nil, default from the model is used

`mcl_player.player_set_textures(player, textures)`

 * Sets player textures
 * `player`: PlayerRef
 * `textures`: array of textures, If `textures` is nil, the default textures from the model def are used

mcl_player.player_get_animation(player)

 * Returns a table containing fields `model`, `textures` and `animation`.
 * Any of the fields of the returned table may be nil.
 * player: PlayerRef

### Model Definition

	{
		animation_speed = 30,            -- Default animation speed, in FPS.
		textures = {"character.png", },  -- Default array of textures.
		visual_size = {x = 1, y = 1},    -- Used to scale the model.
		animations = {
			-- <anim_name> = {x = <start_frame>, y = <end_frame>},
			foo = {x = 0, y = 19},
			bar = {x = 20, y = 39},
		-- ...
		},
	}





## Player settings

```lua
-- Register a new settings button. It will automatically be added to the player
-- settings page.
mcl_player.register_player_settings_button({

	-- The formspec field name that is listened for.
	field = "__mcl_skins",

	-- The icon to display on the button.
	icon = "mcl_skins_button.png",

	-- The tooltip text to add to the button.
	description = S("Select player skin"),

	-- Buttons are displayed in order of devreasing priority.
	priority = 1000,
})

-- Register a new player setting. It will automatically be added to the player
-- settings page.
mcl_player.register_player_setting("mcl_inventory:quick_move_to_craftgrid_", {

	-- Required type of setting. Either "boolean", "enum", or "slider".
	type = "boolean"

	-- Array of enum values with descriptions and - only for type "slider" - ranges.
	-- Required for type "enum" and "slider".
	options = {
		{ name = "0", description = S("None") },
                { min = 10, max = 100, step = 10 } -- ranges are only supported for type "slider"
		{ name = "999", description = S("Unlimited") },
	},

	-- Required short description of setting.
	short_desc = S("Quick move items to craftgrid"),

	-- Optional longer description of setting.
	long_desc = S("Moves items to crafgrid when shift-clicking in inventory instead of moving between hotbar and main inventory. Defaults to the value of the corresponding server setting."),

	-- Optional section this setting belongs to. Default ist "Misc". This
	-- string will be translated in the textdomain of mcl_player.
	section = nil,

	-- Optional callback run when the setting is changed.
	on_change = function(player, setting_name, value)
	end,

	-- Default value used for intializing the settings UI when the player
	-- setting is not explicitly set. Should correspond to the actual
	-- default value used in code affected by this setting (might not always
	-- be possible).
	settings_ui_default = minetest.settings:get_bool("mcl_quick_move_to_craftgrid", false),

	-- Hide the setting for clients with protocol version less than this value.
	min_protocol_version = 47,
}

-- Get the value of a player setting. It will automatically be converted to the
-- correct type. Returns `nil` if setting hasn't been registered or isn't set
-- and no `default` parameter is specified.
mcl_player.get_player_setting(player, name, default)

-- Set the value of a player setting. Setting `value` nil will remove the
-- setting from player meta.
mcl_inventory.set_player_setting(player, name, value)

-- Show the player settings formspec.
mcl_player.show_player_settings(player)

```

## Prolonged use

Prolonged use is a way to implement items which have a behaviour when the player holds down the place or zoom key for a period of time. Items can use this feature by adding the relevant fields to their definition.

This is new, so there could be changes to the api. If you are writing an external mod, do not use this feature unless you are prepared to update your code / incur breakage. The below documentation exists to facilitate internal Mineclonia usage.

### Explanation

`mcl_player` will determine that an item supports prolonged use iff it has a truthy `_mcl_on_prolonged_use_step` field in its definition. If so, it must be a correctly-behaved callback, as described below.

For items which support prolonged use, `mcl_player.start_prolonged_use(player, itemname)` may be called to initiate a prolonged use. In general, it should be called from an `on_place` or `on_secondary_use` callback. mcl_player will automatically call `on_secondary_use` when the player presses zoom while holding an item which supports prolonged use.

In this documentation file, the registered item whose name is passed to `mcl_player.start_prolonged_use` is referred to as the "canonical item" of the prolonged use.

`mcl_player` will interrupt the prolonged use if the player's wield index changes. However, the player's wielditem being different to the canonical item will not cause the prolonged use to be interrupted. This means that the player's wielditem can be changed during the prolonged use (e.g. to get a different wield image, or to change other properties of the item). However, the `_mcl_on_prolonged_use*` callbacks from the canonical item definition will still be used.

Although it doesn't need to be, it is recommended that the canonical item is the item the player is holding when `mcl_player.start_prolonged_use` is called, as this is semantically more correct.

A prolonged use has an associated "context" value, which is `nil` by default. It is passed to each call of the `_mcl_on_prolonged_use_step` callback, which will return the new value of the context (context is set to nil if too few values are returned). mcl_player does not limit what this context can be. Note that any mod can call `mcl_player.start_prolonged_use` with any context value.

### Item definition fields (on the canonical item)

- `_mcl_on_prolonged_use_step(player, wielditem, time, dtime, context)`
Optional function called every globalstep during a prolonged use.
    - `player`: ObjectRef of player doing the prolonged use
    - `wielditem`: ItemStack that player is wielding (may be a different item, see above)
    - `time`: The current duration of the prolonged use.
    - `dtime`: The dtime of the previous globalstep. This has already been added to the value of `time`
    - `context`: The prolonged use context, see above.
Return values:
1. optionally, ItemStack of new item which should replace wielditem. If the itemstack changes, the wielditem change animation will not be played.
2. optionally, the new value of the prolonged use context which will be passed to the next call of this function.

- `_mcl_on_prolonged_use_finish(player, wielditem, reason, time, context)`
Required function called at the end of a prolonged use; it will be called exactly once per prolonged use.
Arguments and return value are as in `_step` (without dtime), but also includes `reason`, which may be:

- mcl_player.prolonged_finish_reason.RELEASE: When the player is no longer pressing either of RMB or zoom.
- mcl_player.prolonged_finish_reason.INTERRUPT: When the player has switched to a different wield index, dropped the item they are prolonged-using, died, left the game, or the server has shut down.
- mcl_player.prolonged_finish_reason.SUCCESS: Never called by mcl_player, you should call this in your `_mcl_on_prolonged_use_step` callback. This should be used when neither of the above reasons apply.

### mcl_player api functions

- `mcl_player.get_prolonged_using(player)`
If the player is currently in a prolonged use, return the name of the canonical item of the prolonged use (the name of the itemstack passed to start_prolonged_use). Otherwise, return nil.

- `mcl_player.start_prolonged_use(player, itemname, context)`
Starts a prolonged use on player ObjectRef `player` where `itemname` is the name of the canonical item. Optionally pass `context` which is the starting value of prolonged use context.

- `mcl_player.finish_prolonged_use(player, reason)`
Finishes a prolonged use on player ObjectRef `player` where `reason` must be a value in `mcl_player.prolonged_finish_reason`. Only to be called during a prolonged use.
mcl_player handles the release reason, and tries to cover all of the cases where a prolonged use should be interrupted, so you probably don't need to call this outside `_mcl_on_prolonged_use_step`
