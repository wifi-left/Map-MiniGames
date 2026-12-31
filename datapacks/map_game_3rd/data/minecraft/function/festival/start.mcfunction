##
## 节日游戏：新开一场（标记参与者、加载场地区块）
##
scoreboard players set festival.state state 1
function minecraft:festival/calc_limit
# 先记录本场参与者（冒险模式玩家），再统一转旁观等待场地加载
tag @a[team=festival,gamemode=adventure] add festival.play
title @a[team=festival] title {"bold":true,"color":"gold","text":"节日游戏"}
title @a[team=festival] subtitle {"color":"yellow","text":"场地加载中……"}
execute in minecraft:overworld run gamemode spectator @a[team=festival]
execute in minecraft:overworld run tp @a[team=festival] 27 28 -375 0 90
execute as @a[team=festival] run function player:clear_effect_and_item
execute in minecraft:overworld run forceload add 1 -401 53 -349
function minecraft:festival/try_reset
