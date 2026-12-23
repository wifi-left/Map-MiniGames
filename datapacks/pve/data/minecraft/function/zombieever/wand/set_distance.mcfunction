# 读取主手自定义魔法棒 distance（旧版 PSTJ，默认约 1 格）
scoreboard players set #pve.wand.dist board 1
execute store result score #pve.wand.dist board run data get entity @s SelectedItem.components."minecraft:custom_data".distance
execute if score #pve.wand.dist board matches ..0 run scoreboard players set #pve.wand.dist board 1
execute store result storage gun:api params.distance int 1 run scoreboard players get #pve.wand.dist board
return 1
