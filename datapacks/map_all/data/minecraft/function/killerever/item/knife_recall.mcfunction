##
## 密室杀手：用空剑收回本人在外的全部飞刀（免费一次）
## 只匹配使用空剑者自己的 park.uuid，不收回队友的飞刀
## 以使用空剑的玩家为 @s 执行
##
scoreboard players operation killer.uid temp = @s park.uuid
scoreboard players set killer.tmp.recall temp 0
# 飞行中的飞刀
execute as @e[type=arrow,tag=killer.knife.fly] at @s if score @s park.uuid = killer.uid temp run function minecraft:killerever/item/knife_recall_one
# 地上的飞刀掉落（含丢空落地和命中后掉落）
execute as @e[type=item,tag=killer.knife.drop] at @s if score @s park.uuid = killer.uid temp run function minecraft:killerever/item/knife_recall_one
execute if score killer.tmp.recall temp matches 0 run return run function minecraft:killerever/item/knife_recall_empty
function minecraft:killerever/item/knife_recall_give
# 消耗本次空剑机会
scoreboard players set @s killer.knife.charge 0
# 空剑被消耗/收回后不留下占位
clear @s paper[custom_data~{killer_item:"knife_empty"}]
tellraw @s ["§a飞刀已回到手中。"]
