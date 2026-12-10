scoreboard players set jumpice.state state 1
## 先tp走关起来
execute in minecraft:overworld run gamemode spectator @a[team=jumpice]
execute as @a[team=jumpice] run function player:clear_effect_and_item

title @a[team=jumpice] title "\u00a7a游戏准备中..."
title @a[team=jumpice] subtitle "\u00a7e请坐和放宽..."
function jumpice/try_reset
