##
## 阳光守卫战：穿透射手（每 2.25 秒对 28 格内范围全部僵尸造成 5 伤害，按等级 ×1.5/×2.0）
## 执行者 = 装置 marker @s
##
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.7 board
function minecraft:sunward/tower/calc_int
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.7 board
function minecraft:sunward/tower/calc_dmg
execute at @s if entity @e[tag=sunward.zombie,distance=..28] facing entity @e[tag=sunward.zombie,distance=..28,sort=furthest,limit=1] eyes run function minecraft:sunward/tower/face_target
execute at @s if entity @e[tag=sunward.zombie,distance=..28] facing entity @e[tag=sunward.zombie,distance=..28,sort=furthest,limit=1] eyes run function minecraft:sunward/fx/beam_pierce
execute at @s as @e[tag=sunward.zombie,distance=..28] at @s run particle minecraft:crit ~ ~1 ~ 0.2 0.2 0.2 0.03 4 normal
execute at @s as @e[tag=sunward.zombie,distance=..28] at @s run function minecraft:sunward/zombie/take_damage
execute at @s run particle minecraft:end_rod ~ ~0.9 ~ 0.2 0.2 0.2 0.02 6 normal
