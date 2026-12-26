##
## 阳光守卫战：新开一场（加载场地区块，等待区块就绪后初始化）
##
scoreboard players set sunward.state state 1
tag @a[team=sunward,gamemode=adventure] add sunward.play
title @a[team=sunward] title {"bold":true,"color":"aqua","text":"阳光守卫战"}
title @a[team=sunward] subtitle {"color":"yellow","text":"场地加载中……"}
execute in minecraft:overworld run gamemode spectator @a[team=sunward]
execute in minecraft:overworld run tp @a[team=sunward] -646 -42 14 0 0
execute as @a[team=sunward] run function player:clear_effect_and_item
execute in minecraft:overworld run forceload add -677 31 -619 141
function minecraft:sunward/try_reset
