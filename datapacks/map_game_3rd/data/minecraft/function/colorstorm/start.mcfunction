scoreboard players set colorstorm.state state 1
## 先tp走关起来
execute in minecraft:overworld run gamemode spectator @a[team=colorstorm]
execute as @a[team=colorstorm] run function player:clear_effect_and_item

title @a[team=colorstorm] title "\u00a7a游戏准备中..."
title @a[team=colorstorm] subtitle "\u00a7e请坐和放宽..."
function minecraft:colorstorm/try_reset
