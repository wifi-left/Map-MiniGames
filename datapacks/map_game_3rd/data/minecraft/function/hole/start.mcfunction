##
## 洞洞墙：新开一场（加载场地区块，等待区块就绪后初始化）
##
scoreboard players set hole.state state 1
# 统一转旁观等待场地加载（hole 队伍成员即本场参与者）
title @a[team=hole] title {"bold":true,"color":"aqua","text":"洞洞墙"}
title @a[team=hole] subtitle {"color":"yellow","text":"场地加载中……"}
execute in minecraft:overworld run gamemode spectator @a[team=hole]
execute in minecraft:overworld run tp @a[team=hole] -726 -53 279 180 0
execute as @a[team=hole] run function player:clear_effect_and_item
execute in minecraft:overworld run forceload add -735 251 -717 288
function minecraft:hole/try_reset
