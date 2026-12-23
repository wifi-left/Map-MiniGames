# 读取主手魔法棒 speed（旧版每 tick 移动次数，默认 1）并换算为引擎速度（20 = 1 格/tick）
scoreboard players set #pve.wand.speed board 1
execute store result score #pve.wand.speed board run data get entity @s SelectedItem.components."minecraft:custom_data".speed
execute if score #pve.wand.speed board matches ..0 run scoreboard players set #pve.wand.speed board 1
scoreboard players set #pve.wand.c20 board 40
scoreboard players operation #pve.wand.speed board *= #pve.wand.c20 board
execute store result storage gun:api params.speed int 1 run scoreboard players get #pve.wand.speed board
return 1
