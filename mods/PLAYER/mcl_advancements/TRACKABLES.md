This is a list of the vanilla trackable events in MCLA

| Name | Trigger conditions | Data format |
|---|---|---|
| `mcl:obtain_item`  | An item entity is picked up by a player, or the player moves an item from a different inventory into their own | Received itemstack |
| `mcl:tame_animal` | An animal is tamed by the player | The luaentity of the tamed animal |
| `mcl:take_item_from_furnace` | A player takes an item directly from the output slot of a furnace, smoker or blast furnace | The itemstack taken |
| `mcl:kill_entity` | A player kills a mob or another player and gets kill credit for it | Table containing: {entity = The luaentity of the killed entity, reason = The `mcl_damage` reason} |
| `mcl:hurt_entity` | A player hurts a mob or another player | Table containing: {entity = The luaentity of the killed entity, damage = damage amount in hp, reason = The `mcl_damage` reason} |
| `mcl:player_is_killed` | A player is killed | Table containing: {reason = The `mcl_damage` reason} |
| `mcl:player_is_hurt` | A player is hurt | Table containing: {damage = damage amount in hp, reason = The `mcl_damage` reason} |
| `mcl:change_dimension` | A dimension change is detected by `mcl_worlds.dimension_change` | Table containing { from = origin dimension, to = destination dimension } |
| `mcl:summon_entity` | A player summons an entity such as iron/snow golem, wither or ender dragon. Currently somewhat inconsistent as to whether it is triggered for nearby players | The luaentitiy summoned |
| `mcl:villager_trade` | A player trades with a villager or wandering trader | Table containing { villager = villager luaentity, stack = itemstack that player took out of the villager's inventory (TODO: Should be trade result) } |
| `mcl:eat_item`  | The player eats an item via `core.do_item_eat` | Itemstack held while eating, before consuming the item |
| `mcl:fill_bucket` | The player fills a bucket - this includes filling with liquids and adding a fish or axolotl to a filled bucket | The bucket's itemstack after filling |
| `mcl:use_totem` | The player uses up a totem of undying when taking otherwise fatal damage | The itemstack of totems |
| `mcl:cure_zombie_villager` | A zombie villager which was fed a golden apple by the player turns into a villager | The villager luaentity (TODO: MC gives the villager and the zombie, not sure how to do that here) |
| `mcl:enchant_item` | A player uses an enchanting table to enchant an item | Table containing {stack = enchanted itemstack after enchanting, levels = the number of levels the player spent to enchant the item} |
| `mcl:use_smithing_table` | A player takes an item from the output slot of a smithing table | Table containing {input = the itemstack in the `upgrade_item` slot, material = the itemstack in the `mineral` slot, template = the itemstack in the `template` slot, output = the itemstack taken from the `upgraded_item` slot } |
| `mcl:effects_changed` | A player's status effects change | Table containing {effects = all effects on player, in format returned by `mcl_potions.all_effects`} (TODO: Effect source field) |
| `mcl:construct_beacon` | A player is within a 20x14x20 cuboid centred on a beacon node when it realises that it has sky access and a pyramid where previously it had either no sky access or a different level of pyramid (TODO: Should this trigger when the beacon level decreases or when beacon deactivates?) | Table containing {level = the power level of the beacon (height of pyramid)} |
| `mcl:lie_in_bed` | A player lies in a bed (not just sets spawn) | nil |
| `mcl:hero_of_the_village` | A raid ends in victory and the player killed at least one raider | nil |
| `mcl:take_item_from_brewing_stand` | A player takes an item directly from an output (listname `stand`) slot of a brewing stand | The ItemStack taken |
| `mcl:enter_end_gateway` | A player is teleported by an `mcl_portals:portal_gateway` node (TODO: (maybe) This is not in MC, they detect it with the possibly expensive checking whether the player has entered a node) | Table containing {from = the vector position of the origin gateway, to = the vector position of the destination} |
| `mcl:using_item` | Triggered in multiple cases, from different parts of the MCLA code. The passed data contains the itemstack being used by the player (presumably the wielded item or offhand).
The specific scenarios are:
- Every globalstep when the player is eating (for a single globalstep if instant eat is enabled). Item: the food
- Every globalstep when a player is charging a bow or crossbow, but not when shooting a crossbow. Item: the bow/crossbow (`mcl_bows` uses separate items for different charge states so this isn't really suitable for checking against / external use yet)
- Every globalstep when a player is looking through a spyglass. Item: the spyglass

TODO: Presumably extra stuff has to be done to make this work with the CSM
TODO: Check whether the behaviour is standard at the first and last globalstep of using an item
TODO: Should it run for crossbow shooting?
TODO: Should it run for instant eating?
TODO: Should using eyes of ender trigger this?
| Table containing {stack = An ItemStack as described previously} |
| `mcl:dig_bee_nest` | A player digs a bee hive or bee nest | Table containing: { node = the name of the node dug, wielditem = the ItemStack the player was holding while they dug the hive }
TODO: Internal node names used
|

