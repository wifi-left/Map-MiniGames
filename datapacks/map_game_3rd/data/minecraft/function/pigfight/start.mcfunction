scoreboard players set pigfight.state state 1
## 先tp走关起来
execute in minecraft:overworld run gamemode spectator @a[team=pigfight]
execute as @a[team=pigfight] run function player:clear_effect_and_item

scoreboard players operation pigfight.settings.weapon board = pigfight.settings.weapon state
scoreboard players operation pigfight.settings.vehicle board = pigfight.settings.vehicle state
execute if score pigfight.settings.weapon board matches 0 store result score pigfight.settings.weapon board run random value 1..5
execute if score pigfight.settings.vehicle board matches 0 store result score pigfight.settings.vehicle board run random value 1..3

title @a[team=pigfight] title "\u00a7a游戏准备中..."
title @a[team=pigfight] subtitle "\u00a7e请坐和放宽..."
function pigfight/try_reset
spawnpoint @a[gamemode=adventure,team=pigfight] 35 13 -202
