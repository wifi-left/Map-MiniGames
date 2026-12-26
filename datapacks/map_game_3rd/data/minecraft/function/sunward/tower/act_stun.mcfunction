##
## 眩晕塔（dtype 10）：定身 10 格内最近僵尸 2 秒并造成少量伤害
##
execute at @s as @e[tag=sunward.zombie,distance=..10,sort=nearest,limit=1] run tag @s add sunward.z.hit
scoreboard players operation @s sunward.cd = sunward.dcfg.int.10 board
function minecraft:sunward/tower/calc_int
execute unless entity @e[tag=sunward.z.hit] run return 0
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.10 board
function minecraft:sunward/tower/calc_dmg
execute as @e[tag=sunward.z.hit,limit=1] run scoreboard players set @s sunward.zstun 40
execute as @e[tag=sunward.z.hit,limit=1] at @s run function minecraft:sunward/zombie/take_damage
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:end_rod ~ ~1 ~ 0.25 0.25 0.25 0.05 8 normal
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.3 0.3 0.3 0.03 6 normal
execute at @s run playsound block.note_block.pling player @a[team=sunward] ~ ~ ~ 0.7 1.6 1
tag @e[tag=sunward.z.hit] remove sunward.z.hit
