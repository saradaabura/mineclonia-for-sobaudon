# `mcl_achievements`
This registers the achievements for mineclonia using the awards mod.

## API
`reward_xp` - this is a new optional field for award definitions detailing the amount of XP an award/achievement gives when it is granted


## New `mcl_achievements` api

`mcl_achievements` allows achievements to subscribe to 'trackable' events,
such as the player obtaining an item, taming an animal, or killing a mob.

Achievements registered with `mcl_achievements` have an optional persistent per-player
state associated with the achievement, and a function which is called when a trackable
event occurs, which can update the state and decide whether to grant the advancement.

### Trackables

A trackable event is specific to a player and represents something that happens in the game.
Although each trackable event is called on one player at a time, some things in the game
could trigger trackable events on multiple players.

A trackable event has two parts: the name of the event,
and some data which is given when the event occurs.
For example, the trackable event for obtaining an item has the name `"mcl:obtain_item"`
and the associated data is the itemstring of the obtained item.
The data can be of any type, and the type is not checked,
but the data associated with a particular trackable should be of a consistent format.

Trackable events don't need to be "registered" per se in this mod,
they are identified by their name so you just need to make the mod in which the event
is detected call the `mcl_achievements.notify_trackable` function with the relevant data
when the event happens, and any achievement definitions should add the trackable name in
their `subscribed` field and accept the right data in their `on_trackable` function.

### `mcl_achievements.register_achievement(name, def)`

`name` is the achievement's technical name (which seems to be written as `mcl:nameInCamelCase`)
`def` is the definition table, which includes all of the fields
required by the `awards` mod (except "trigger"), and also these fields
which allow it to use the new system:

`def.subscribed` should be an array of strings.
Each string is the technical name of a trackable, and all of the trackables will be subscribed to.

`def.initial_state` should be either `nil` or a table that can be copied with `table.copy` and serialized
It is the first state passed to the `on_trackable` function.

`def.on_trackable` is a function called whenever one if the subscribed trackable events occurs.
It takes four arguments (although in lua you only need to declare the ones you need in the signature)
The arguments to `def.on_trackable` should be:
- `trackable_name`: The name of the trackable triggered, useful if an achievement is subscribed to more than one
- `event_data`: The data that is associated with this trackable event, see the Trackable section
- `current_state`: The current value of the state table (or nil) associated with this advancement for this player
The first time this function is called, the value is set to `def.initial_state`.
- `player`: ObjRef of the player on whom the trackable event was triggered

The return values of `def.on_trackable` should be:
- `unlocked`: a boolean value representing whether the advancement should be unlocked
- `new_state`: the new value of the player-specific state associate with this advancement

Because of how lua works:
If no state is required, then one return value will suffice.
If the achievement hasn't been unlocked, you can return nothing as nil is falsy

### `mcl_achievements.notify_trackable(name, player, data)`

Notify this mod that a trackable event has occurred.
This calls `on_trackable` on all achievements subscribed to this event,
potentially unlocking advancements.

Arguments:
`name`: The technical name of the trackable event
`player`: The player on whom to call the trackable event
`data`: The data associated with this instance of the event.
It can be of any type, but should be what the achievement `on_trackable`
functions are expecting.

Returns nothing
