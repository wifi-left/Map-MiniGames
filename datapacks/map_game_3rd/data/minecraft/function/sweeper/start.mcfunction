
##
## 方块扫雷：开始初始化
##
scoreboard players set sweeper.state state 1
# 先记录当前等待区的上场玩家，再把所有人切到旁观准备传送
tag @a[team=sweeper,gamemode=adventure] add sweeper.play
execute in minecraft:overworld run gamemode spectator @a[team=sweeper]
execute as @a[tag=sweeper.play] run function player:clear_effect_and_item

title @a[team=sweeper] title "\u00a7a游戏准备中..."
title @a[team=sweeper] subtitle "\u00a7e请坐和放宽..."
# 强制加载棋盘、档案 marker 与观战/传送区域所在区块；由 tick 状态 1 等待区块就绪后再初始化
execute in minecraft:overworld run forceload add -459 281 -445 295
function minecraft:sweeper/reset
