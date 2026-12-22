##
## 掉落：按玩家 platform_drop.spawn（0..7）传送到顶部 8 个出生点之一（水平朝向中心，pitch 保持当前 ~）
##
execute if score @s platform_drop.spawn matches 0 in minecraft:overworld run tp @s -371 13 365 -90 ~
execute if score @s platform_drop.spawn matches 1 in minecraft:overworld run tp @s -370 13 362 -45 ~
execute if score @s platform_drop.spawn matches 2 in minecraft:overworld run tp @s -367 13 361 0 ~
execute if score @s platform_drop.spawn matches 3 in minecraft:overworld run tp @s -364 13 362 45 ~
execute if score @s platform_drop.spawn matches 4 in minecraft:overworld run tp @s -363 13 365 90 ~
execute if score @s platform_drop.spawn matches 5 in minecraft:overworld run tp @s -364 13 368 135 ~
execute if score @s platform_drop.spawn matches 6 in minecraft:overworld run tp @s -367 13 369 180 ~
execute if score @s platform_drop.spawn matches 7 in minecraft:overworld run tp @s -370 13 368 -135 ~
