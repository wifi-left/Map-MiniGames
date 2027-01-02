##
## 盲盒拍卖会：开始初始化
##
scoreboard players set auction.state state 1
# 把所有人切到旁观准备传送（auction 队伍成员即本场参与者）
execute in minecraft:overworld run gamemode spectator @a[team=auction]
execute as @a[team=auction] run function player:clear_effect_and_item

title @a[team=auction] title "§a游戏准备中..."
title @a[team=auction] subtitle "§e请坐和放宽..."
function minecraft:auction/reset
