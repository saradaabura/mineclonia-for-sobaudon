This is a list of the vanilla trackable events in MCLA

| Name | Trigger conditions | Data format |
|---|---|---|
| `mcl:obtain_item`  | An item entity is picked up by a player, or the player moves an item from a different inventory into their own | Itemstring of received item |
| `mcl:tame_animal` | An animal is tamed by the player | The luaentity of the tamed animal |
| `mcl:take_item_from_furnace` | A player takes an item directly from the output slot of a furnace, smoker or blast furnace | The itemstack taken |
| `mcl:kill_entity` | A player kills a mob or another player and gets kill credit for it | The luaentity of the killed entity |
