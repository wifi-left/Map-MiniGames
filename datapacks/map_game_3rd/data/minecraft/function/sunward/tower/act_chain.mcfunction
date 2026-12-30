##
## 连锁闪电塔（dtype 12）：击中最近僵尸并向 6 格内至多 2 个额外目标跳跃
##
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.12 board
function minecraft:sunward/tower/calc_int
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.12 board
function minecraft:sunward/tower/calc_dmg
tag @e[tag=sunward.z.c1] remove sunward.z.c1
tag @e[tag=sunward.z.c2] remove sunward.z.c2
tag @e[tag=sunward.z.c3] remove sunward.z.c3
execute at @s as @e[tag=sunward.zombie,distance=..12,sort=nearest,limit=1] run tag @s add sunward.z.c1
execute unless entity @e[tag=sunward.z.c1] run return 0
execute at @e[tag=sunward.z.c1,limit=1] as @e[tag=sunward.zombie,distance=..6,tag=!sunward.z.c1,sort=nearest,limit=1] run tag @s add sunward.z.c2
execute if entity @e[tag=sunward.z.c2] at @e[tag=sunward.z.c2,limit=1] as @e[tag=sunward.zombie,distance=..6,tag=!sunward.z.c1,tag=!sunward.z.c2,sort=nearest,limit=1] run tag @s add sunward.z.c3
execute at @s facing entity @e[tag=sunward.z.c1,limit=1] eyes run function minecraft:sunward/fx/beam_pierce
execute at @e[tag=sunward.z.c1,limit=1] run particle minecraft:end_rod ~ ~1 ~ 0.25 0.25 0.25 0.05 8 normal
execute at @e[tag=sunward.z.c2,limit=1] run particle minecraft:end_rod ~ ~1 ~ 0.25 0.25 0.25 0.05 8 normal
execute at @e[tag=sunward.z.c3,limit=1] run particle minecraft:end_rod ~ ~1 ~ 0.25 0.25 0.25 0.05 8 normal
execute as @e[tag=sunward.z.c1] at @s run function minecraft:sunward/zombie/take_damage
execute as @e[tag=sunward.z.c2] at @s run function minecraft:sunward/zombie/take_damage
execute as @e[tag=sunward.z.c3] at @s run function minecraft:sunward/zombie/take_damage
execute as @e[tag=sunward.z.c1] at @s run particle minecraft:crit ~ ~1 ~ 0.2 0.2 0.2 0.05 6 normal
execute as @e[tag=sunward.z.c2] at @s run particle minecraft:crit ~ ~1 ~ 0.2 0.2 0.2 0.05 6 normal
execute as @e[tag=sunward.z.c3] at @s run particle minecraft:crit ~ ~1 ~ 0.2 0.2 0.2 0.05 6 normal
tag @e[tag=sunward.z.c1] remove sunward.z.c1
tag @e[tag=sunward.z.c2] remove sunward.z.c2
tag @e[tag=sunward.z.c3] remove sunward.z.c3
execute at @s run playsound block.dispenser.launch player @a[team=sunward] ~ ~ ~ 0.7 1.7 0
