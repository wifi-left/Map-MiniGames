##
## 幽匿潜行：开始初始化（加载场地并进入重置流程）
##
scoreboard players set sculk.state state 1
# 参与者在转旁观前先以 sculk.gems=0 标记（0.. 即本场参与者；旁观者无此分数）
scoreboard players set @a[team=sculk,gamemode=adventure] sculk.gems 0
execute in minecraft:overworld run gamemode spectator @a[team=sculk]
execute as @a[team=sculk,scores={sculk.gems=0..}] run function player:clear_effect_and_item

title @a[team=sculk] title "§a游戏准备中..."
title @a[team=sculk] subtitle "§e请坐和放宽..."
execute in minecraft:overworld run forceload add -410 186 -325 337
function minecraft:sculk/try_reset
