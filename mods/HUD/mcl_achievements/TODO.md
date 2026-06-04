Debt:
- Should advancement data be deleted and function no longer called after unlock?
- Put wolf/cat variants under their definition `mobs_mc.wolf` and not `mobs_mc`
- Make hot stuff an obtain item advancement by making `mcl:obtain_item` trigger when item is swapped (like a bucket)
- Decide when `mcl:summon_entity` should have a direct summoner or just nearby players
- Get Adventuring Time to work

Further:
- Understand/standardise damage and knockback so that the combat trackables can work
- Write all of the descriptions, icons, advancement names, categories
- Transfer all of the remaining advancements
- Implement the new advancements
- Make new advancement UI
- Thereby remove dependency on awards, but add compat code (and rename to `mcl_advancements`)

Unrelated:
- In creative mode with full inv, items should still be picked up
- Decide on bucket behaviour in creative mode
- Standardise bucket empty code
- Remove hardcoding of bucket behaviour in `mcl_furnaces`
- Make zombie horses spawn naturally
- Add some api to get the canonical itemname, so you don't have to check `_enchanted` (and maybe other things?)
- Fix knockback with shields
- Decide whether eating callbacks should be able to cancel eating (`core.do_item_eat` override disables this)
- Make `/findbiome` work in different dimensions
- Should lapis be consumed when enchanting in creative mode?
- Does warped fungus on stick take durability damage?
- More items should use `_mcl_eat_effect` instead of on eat callback
