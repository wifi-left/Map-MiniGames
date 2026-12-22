# 玩家进入非黄色羊毛区域或掉出场地时传送回当前击球出生点
execute if block ~ ~-1 ~ red_wool run function minecraft:ballgame/bowls/player/zone_reset
execute if block ~ ~-1 ~ black_wool run function minecraft:ballgame/bowls/player/zone_reset
execute if block ~ ~-1 ~ lime_wool run function minecraft:ballgame/bowls/player/zone_reset
execute if block ~ ~-1 ~ green_wool run function minecraft:ballgame/bowls/player/zone_reset
execute if block ~ ~-1 ~ pink_wool run function minecraft:ballgame/bowls/player/zone_reset
scoreboard players set bowl.tmp.py temp 0
execute store result score bowl.tmp.py temp run data get entity @s Pos[1] 100
scoreboard players set bowl.tmp.pymin temp -5900
execute if score bowl.tmp.py temp < bowl.tmp.pymin temp run function minecraft:ballgame/bowls/player/zone_reset
