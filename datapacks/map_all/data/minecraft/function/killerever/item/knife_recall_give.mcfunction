##
## 密室杀手：按收回数量返还飞刀（递归，以使用空剑的玩家为 @s）
##
function minecraft:killerever/game/item_knife
scoreboard players remove killer.tmp.recall temp 1
execute if score killer.tmp.recall temp matches 1.. run function minecraft:killerever/item/knife_recall_give
