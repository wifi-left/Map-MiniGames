##
## 阳光守卫战：范围溅射（每 1.35 秒对 8 格内最近僵尸及其周围 6 格内僵尸造成 4 伤害，按等级 ×1.5/×2.0）
## 执行者 = 装置 marker @s
##
execute at @s as @e[tag=sunward.zombie,distance=..8,sort=nearest,limit=1] run tag @s add sunward.z.hit
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.8 board
function minecraft:sunward/tower/calc_int
execute unless entity @e[tag=sunward.zombie,tag=sunward.z.hit] run return 0
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.8 board
function minecraft:sunward/tower/calc_dmg
execute at @s facing entity @e[tag=sunward.z.hit,limit=1] eyes run function minecraft:sunward/fx/beam_fire
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:flame ~ ~1 ~ 0.4 0.4 0.4 0.05 12 normal
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:lava ~ ~1 ~ 0.3 0.3 0.3 0.02 4 normal
execute at @e[tag=sunward.z.hit,limit=1] as @e[tag=sunward.zombie,distance=..6] at @s run function minecraft:sunward/zombie/take_damage
tag @e[tag=sunward.z.hit] remove sunward.z.hit
execute at @s run particle minecraft:flame ~ ~0.8 ~ 0.4 0.4 0.4 0.03 10 normal
