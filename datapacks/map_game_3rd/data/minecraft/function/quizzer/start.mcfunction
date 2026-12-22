##
## 方块问答王：开始初始化
##
scoreboard players set quizzer.state state 1
# 先记录当前等待区的上场玩家，再把所有人切到旁观准备传送
tag @a[tag=quizzer.play] remove quizzer.play
tag @a[team=quizzer,gamemode=adventure] add quizzer.play
execute in minecraft:overworld run gamemode spectator @a[team=quizzer]
execute as @a[tag=quizzer.play] run function player:clear_effect_and_item

title @a[team=quizzer] title "§a游戏准备中..."
title @a[team=quizzer] subtitle "§e请坐和放宽..."
# 强制加载答题区、档案 marker 与展示区所在区块；由 tick 状态 1 等待区块就绪后再初始化
execute in minecraft:overworld run forceload add -452 419 -451 433
function minecraft:quizzer/reset
