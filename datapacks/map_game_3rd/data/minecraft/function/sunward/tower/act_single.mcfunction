##
## 阳光守卫战：单体射手（每 0.7 秒对范围 16 内最近僵尸造成 3 伤害，按等级 ×1.5/×2.0）
## 执行者 = 装置 marker @s
##
execute at @s as @e[tag=sunward.zombie,distance=..16,sort=nearest,limit=1] run tag @s add sunward.z.hit
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.2 board
function minecraft:sunward/tower/calc_int
execute unless entity @e[tag=sunward.zombie,tag=sunward.z.hit] run return 0
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.2 board
function minecraft:sunward/tower/calc_dmg
execute at @s facing entity @e[tag=sunward.z.hit,limit=1] eyes run function minecraft:sunward/tower/face_target
execute at @s facing entity @e[tag=sunward.z.hit,limit=1] eyes run function minecraft:sunward/fx/beam_single
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:crit ~ ~1 ~ 0.2 0.2 0.2 0.05 8 normal
execute as @e[tag=sunward.zombie,tag=sunward.z.hit,limit=1] at @s run function minecraft:sunward/zombie/take_damage
tag @e[tag=sunward.z.hit] remove sunward.z.hit
execute at @s run playsound block.dispenser.launch player @a[team=sunward] ~ ~ ~ 0.7 1.4 0
