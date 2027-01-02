
##
## 方块扫雷：开始初始化
##
scoreboard players set sweeper.state state 1
# 参与者保持冒险模式等待加载，其余队伍成员（旁观者）统一为旁观模式（resetover 以队伍+冒险模式识别参与者）
execute in minecraft:overworld run gamemode spectator @a[team=sweeper,gamemode=!adventure]
execute as @a[team=sweeper,gamemode=adventure] run function player:clear_effect_and_item

title @a[team=sweeper] title "\u00a7a游戏准备中..."
title @a[team=sweeper] subtitle "\u00a7e请坐和放宽..."
# 强制加载棋盘、档案 marker 与观战/传送区域所在区块；由 tick 状态 1 等待区块就绪后再初始化
execute in minecraft:overworld run forceload add -459 281 -445 295
function minecraft:sweeper/reset
