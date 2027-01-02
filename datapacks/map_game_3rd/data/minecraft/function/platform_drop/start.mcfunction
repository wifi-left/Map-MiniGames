##
## 掉落：新开一场（加载场地区块，等待区块就绪后初始化）
##
scoreboard players set platform_drop.state state 1
# 先为队伍成员标记非参与者颜色 0，再给本场参与者（冒险模式玩家）分配 1..16 颜色并统一转旁观等待场地加载
scoreboard players set @a[team=platform_drop] platform_drop.color 0
execute as @a[team=platform_drop,gamemode=adventure] run function minecraft:platform_drop/color/assign_join
title @a[team=platform_drop] title {"bold":true,"color":"aqua","text":"掉落"}
title @a[team=platform_drop] subtitle {"color":"yellow","text":"场地加载中……"}
execute in minecraft:overworld run gamemode spectator @a[team=platform_drop]
execute in minecraft:overworld run tp @a[team=platform_drop] -367 10 365 0 90
execute as @a[team=platform_drop] run function player:clear_effect_and_item
execute in minecraft:overworld run forceload add -383 349 -351 381
function minecraft:platform_drop/try_reset
