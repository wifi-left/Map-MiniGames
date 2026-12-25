##
## 采蜜大作战：新开一场（记录参与者、传送到起点，等待区块就绪后重置）
##
scoreboard players set finder.state state 1
team modify finder friendlyFire true
tag @a[team=finder,gamemode=adventure] add finder.play
execute as @a[tag=finder.play] run function player:clear_effect_and_item
execute in minecraft:overworld run tp @a[team=finder,gamemode=!creative] 120 -44 545 180 0
execute in minecraft:overworld run gamemode spectator @a[team=finder]
title @a[team=finder] title {"bold":true,"color":"yellow","text":"采蜜大作战"}
title @a[team=finder] subtitle {"color":"gray","text":"场地加载中……"}
execute in minecraft:overworld run forceload add 148 519 20 661
schedule function minecraft:finder/reset 1s replace
