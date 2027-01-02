##
## 方块问答王：开始初始化
##
scoreboard players set quizzer.state state 1
# 参与者保持冒险模式等待区块加载，其余队伍成员（旁观者）统一为旁观模式（resetover 以队伍+冒险模式识别参与者）
execute in minecraft:overworld run gamemode spectator @a[team=quizzer,gamemode=!adventure]
execute as @a[team=quizzer,gamemode=adventure] run function player:clear_effect_and_item

title @a[team=quizzer] title "§a游戏准备中..."
title @a[team=quizzer] subtitle "§e请坐和放宽..."
# 强制加载答题区、档案 marker 与展示区所在区块；由 tick 状态 1 等待区块就绪后再初始化
execute in minecraft:overworld run forceload add -452 419 -451 433
function minecraft:quizzer/reset
