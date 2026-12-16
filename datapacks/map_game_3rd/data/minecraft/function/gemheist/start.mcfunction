##
## 宝石大劫案：开始初始化（进入重置流程）
##
scoreboard players set gemheist.state state 1
execute in minecraft:overworld run gamemode spectator @a[team=gemheist.wait]
execute as @a[team=gemheist.wait] run function player:clear_effect_and_item

title @a[team=gemheist.wait] title "\u00a7a游戏准备中..."
title @a[team=gemheist.wait] subtitle "\u00a7e请坐和放宽..."
function minecraft:gemheist/try_reset
