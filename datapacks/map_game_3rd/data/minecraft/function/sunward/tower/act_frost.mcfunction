##
## 阳光守卫战：寒冰减速（每 1.8 秒对范围 10 内最近僵尸造成 1 伤害并减速 40% 持续 2 秒）
## 执行者 = 装置 marker @s
##
execute at @s as @e[tag=sunward.zombie,distance=..10,sort=nearest,limit=1] run tag @s add sunward.z.hit
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.3 board
function minecraft:sunward/tower/calc_int
execute unless entity @e[tag=sunward.zombie,tag=sunward.z.hit] run return 0
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.3 board
function minecraft:sunward/tower/calc_dmg
execute at @s facing entity @e[tag=sunward.z.hit,limit=1] eyes run function minecraft:sunward/tower/face_target
execute at @s facing entity @e[tag=sunward.z.hit,limit=1] eyes run function minecraft:sunward/fx/beam_frost
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:snowflake ~ ~1 ~ 0.3 0.3 0.3 0.04 10 normal
execute as @e[tag=sunward.zombie,tag=sunward.z.hit,limit=1] at @s run function minecraft:sunward/zombie/apply_slow
execute as @e[tag=sunward.zombie,tag=sunward.z.hit,limit=1] at @s run function minecraft:sunward/zombie/take_damage
tag @e[tag=sunward.z.hit] remove sunward.z.hit
execute at @s run particle minecraft:snowflake ~ ~0.8 ~ 0.3 0.3 0.3 0.03 8 normal
