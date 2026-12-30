##
## 天罚塔（塔Boss，dtype 18）：每 5.4 秒对 12 格内最多 4 个僵尸造成高额天罚伤害
##
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.18 board
function minecraft:sunward/tower/calc_int
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.18 board
function minecraft:sunward/tower/calc_dmg
tag @e[tag=sunward.z.hit] remove sunward.z.hit
execute at @s as @e[tag=sunward.zombie,distance=..12,sort=nearest,limit=4] run tag @s add sunward.z.hit
execute unless entity @e[tag=sunward.z.hit] run return 0
execute at @e[tag=sunward.z.hit] run particle minecraft:end_rod ~ ~1 ~ 0.2 0.2 0.2 0.05 8 normal
execute at @e[tag=sunward.z.hit] run particle minecraft:crit ~ ~1 ~ 0.3 0.3 0.3 0.05 10 normal
execute as @e[tag=sunward.z.hit] at @s run function minecraft:sunward/zombie/take_damage
tag @e[tag=sunward.z.hit] remove sunward.z.hit
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 1 0.8 0
