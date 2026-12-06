##
## 密室杀手：飞刀回到杀手手中（以杀手为 @s）
##
function minecraft:killerever/game/item_knife
scoreboard players set killer.tmp.return temp 1
tellraw @s ["§a飞刀已回到手中。"]
particle minecraft:crit ~ ~ ~ 0 0 0 1 5 normal @a
