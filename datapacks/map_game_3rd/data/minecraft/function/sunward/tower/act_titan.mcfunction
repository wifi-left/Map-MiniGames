##
## 泰坦炮塔（塔Boss，dtype 17）：每 3.6 秒对 12 格内最近僵尸造成高额单发伤害
##
execute at @s as @e[tag=sunward.zombie,distance=..12,sort=nearest,limit=1] run tag @s add sunward.z.hit
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.17 board
function minecraft:sunward/tower/calc_int
execute unless entity @e[tag=sunward.z.hit] run return 0
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.17 board
function minecraft:sunward/tower/calc_dmg
execute at @s facing entity @e[tag=sunward.z.hit,limit=1] eyes run function minecraft:sunward/tower/face_target
execute at @s facing entity @e[tag=sunward.z.hit,limit=1] eyes run function minecraft:sunward/fx/beam_pierce
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:explosion ~ ~1 ~ 0.3 0.3 0.3 0.05 12 normal
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:large_smoke ~ ~1 ~ 0.3 0.3 0.3 0.03 8 normal
execute as @e[tag=sunward.z.hit,limit=1] at @s run function minecraft:sunward/zombie/take_damage
tag @e[tag=sunward.z.hit] remove sunward.z.hit
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 0.8 1.4 0
