# 巨树度假村：开局玩家分散点（8 个出生点）
execute store result score killer.temp temp run random value 1..8
execute if score killer.temp temp matches 1 run tp @s -358 -38 -392 0 0
execute if score killer.temp temp matches 2 run tp @s -365 -38 -370 0 0
execute if score killer.temp temp matches 3 run tp @s -362 -38 -358 0 0
execute if score killer.temp temp matches 4 run tp @s -355 -38 -358 0 0
execute if score killer.temp temp matches 5 run tp @s -365 -38 -346 0 0
execute if score killer.temp temp matches 6 run tp @s -358 -38 -324 0 0
execute if score killer.temp temp matches 7 run tp @s -361 -47 -334 0 0
execute if score killer.temp temp matches 8 run tp @s -360 -47 -382 0 0
