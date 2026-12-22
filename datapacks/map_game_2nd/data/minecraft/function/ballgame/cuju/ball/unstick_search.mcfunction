# 通用卡墙检测：从方块中心出发，按距离 1→6 搜索最近的空气格（上方也为空气）并弹出（水平优先）
execute at @s align xyz positioned ~0.5 ~0.5 ~0.5 run tp @s ~ ~ ~
scoreboard players set cuju.ud board 0
execute if score cuju.ud board matches 0 at @s positioned ~1 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 1
execute if score cuju.ud board matches 0 at @s positioned ~-1 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 2
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~1 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 3
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~-1 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 4
execute if score cuju.ud board matches 0 at @s positioned ~ ~1 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 5
execute if score cuju.ud board matches 0 at @s positioned ~ ~-1 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 6
execute if score cuju.ud board matches 0 at @s positioned ~2 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 7
execute if score cuju.ud board matches 0 at @s positioned ~-2 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 8
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~2 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 9
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~-2 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 10
execute if score cuju.ud board matches 0 at @s positioned ~ ~2 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 11
execute if score cuju.ud board matches 0 at @s positioned ~ ~-2 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 12
execute if score cuju.ud board matches 0 at @s positioned ~3 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 13
execute if score cuju.ud board matches 0 at @s positioned ~-3 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 14
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~3 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 15
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~-3 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 16
execute if score cuju.ud board matches 0 at @s positioned ~ ~3 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 17
execute if score cuju.ud board matches 0 at @s positioned ~ ~-3 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 18
execute if score cuju.ud board matches 0 at @s positioned ~4 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 19
execute if score cuju.ud board matches 0 at @s positioned ~-4 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 20
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~4 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 21
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~-4 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 22
execute if score cuju.ud board matches 0 at @s positioned ~ ~4 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 23
execute if score cuju.ud board matches 0 at @s positioned ~ ~-4 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 24
execute if score cuju.ud board matches 0 at @s positioned ~5 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 25
execute if score cuju.ud board matches 0 at @s positioned ~-5 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 26
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~5 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 27
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~-5 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 28
execute if score cuju.ud board matches 0 at @s positioned ~ ~5 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 29
execute if score cuju.ud board matches 0 at @s positioned ~ ~-5 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 30
execute if score cuju.ud board matches 0 at @s positioned ~6 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 31
execute if score cuju.ud board matches 0 at @s positioned ~-6 ~ ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 32
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~6 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 33
execute if score cuju.ud board matches 0 at @s positioned ~ ~ ~-6 if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 34
execute if score cuju.ud board matches 0 at @s positioned ~ ~6 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 35
execute if score cuju.ud board matches 0 at @s positioned ~ ~-6 ~ if block ~ ~ ~ air if block ~ ~1 ~ air run scoreboard players set cuju.ud board 36
execute if score cuju.ud board matches 1 at @s run tp @s ~1 ~ ~
execute if score cuju.ud board matches 2 at @s run tp @s ~-1 ~ ~
execute if score cuju.ud board matches 3 at @s run tp @s ~ ~ ~1
execute if score cuju.ud board matches 4 at @s run tp @s ~ ~ ~-1
execute if score cuju.ud board matches 5 at @s run tp @s ~ ~1 ~
execute if score cuju.ud board matches 6 at @s run tp @s ~ ~-1 ~
execute if score cuju.ud board matches 7 at @s run tp @s ~2 ~ ~
execute if score cuju.ud board matches 8 at @s run tp @s ~-2 ~ ~
execute if score cuju.ud board matches 9 at @s run tp @s ~ ~ ~2
execute if score cuju.ud board matches 10 at @s run tp @s ~ ~ ~-2
execute if score cuju.ud board matches 11 at @s run tp @s ~ ~2 ~
execute if score cuju.ud board matches 12 at @s run tp @s ~ ~-2 ~
execute if score cuju.ud board matches 13 at @s run tp @s ~3 ~ ~
execute if score cuju.ud board matches 14 at @s run tp @s ~-3 ~ ~
execute if score cuju.ud board matches 15 at @s run tp @s ~ ~ ~3
execute if score cuju.ud board matches 16 at @s run tp @s ~ ~ ~-3
execute if score cuju.ud board matches 17 at @s run tp @s ~ ~3 ~
execute if score cuju.ud board matches 18 at @s run tp @s ~ ~-3 ~
execute if score cuju.ud board matches 19 at @s run tp @s ~4 ~ ~
execute if score cuju.ud board matches 20 at @s run tp @s ~-4 ~ ~
execute if score cuju.ud board matches 21 at @s run tp @s ~ ~ ~4
execute if score cuju.ud board matches 22 at @s run tp @s ~ ~ ~-4
execute if score cuju.ud board matches 23 at @s run tp @s ~ ~4 ~
execute if score cuju.ud board matches 24 at @s run tp @s ~ ~-4 ~
execute if score cuju.ud board matches 25 at @s run tp @s ~5 ~ ~
execute if score cuju.ud board matches 26 at @s run tp @s ~-5 ~ ~
execute if score cuju.ud board matches 27 at @s run tp @s ~ ~ ~5
execute if score cuju.ud board matches 28 at @s run tp @s ~ ~ ~-5
execute if score cuju.ud board matches 29 at @s run tp @s ~ ~5 ~
execute if score cuju.ud board matches 30 at @s run tp @s ~ ~-5 ~
execute if score cuju.ud board matches 31 at @s run tp @s ~6 ~ ~
execute if score cuju.ud board matches 32 at @s run tp @s ~-6 ~ ~
execute if score cuju.ud board matches 33 at @s run tp @s ~ ~ ~6
execute if score cuju.ud board matches 34 at @s run tp @s ~ ~ ~-6
execute if score cuju.ud board matches 35 at @s run tp @s ~ ~6 ~
execute if score cuju.ud board matches 36 at @s run tp @s ~ ~-6 ~