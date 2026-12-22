##
## 节奏回响：开始初始化
##
scoreboard players set rhythm.state state 1
# 先记录当前等待区的上场玩家，再把所有人切到旁观准备传送
tag @a[team=rhythm,gamemode=adventure] add rhythm.play
execute in minecraft:overworld run gamemode spectator @a[team=rhythm]
execute as @a[team=rhythm] run function player:clear_effect_and_item

title @a[team=rhythm] title "§a游戏准备中..."
title @a[team=rhythm] subtitle "§e请坐和放宽..."
# 强制加载游戏区与音符区所在区块；由 tick 状态 1 等待区块就绪后再初始化（确保玩家名探测可用）
execute in minecraft:overworld run forceload add -456 332 -448 345
function minecraft:rhythm/reset
