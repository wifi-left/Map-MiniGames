##
## 霜冻领域塔（dtype 13）：每轮对 7 格内全部僵尸造成少量伤害并减速
##
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.13 board
function minecraft:sunward/tower/calc_int
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.13 board
function minecraft:sunward/tower/calc_dmg
execute at @s as @e[tag=sunward.zombie,distance=..7] at @s run function minecraft:sunward/zombie/apply_slow
execute at @s as @e[tag=sunward.zombie,distance=..7] at @s run function minecraft:sunward/zombie/take_damage
execute at @s run particle minecraft:snowflake ~ ~1 ~ 2.0 0.2 2.0 0.02 16 normal
execute at @s run playsound block.glass.break player @a[team=sunward] ~ ~ ~ 0.35 1.9 0
