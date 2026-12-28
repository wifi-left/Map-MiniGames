##
## 激流回旋：新开一场（传送到 parkourworld 等候点并等待场地加载）
##
scoreboard players set riptide.state state 1
title @a[team=riptide] title {"bold":true,"color":"aqua","text":"激流回旋"}
title @a[team=riptide] subtitle {"color":"yellow","text":"场地加载中……"}
execute in parkourworld run gamemode spectator @a[team=riptide]
execute in parkourworld run tp @a[team=riptide] 642 -41 -108 0 0
execute as @a[team=riptide] run function player:clear_effect_and_item
# 仅加载重置/起点玻璃墙相关的小区块（约 2 个区块），不做整张场地全区域 forceload
execute in parkourworld run forceload add 640 -1 643 9
function minecraft:riptide/try_reset
