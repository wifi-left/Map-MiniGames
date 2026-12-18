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
function minecraft:quizzer/reset
