##
## 毒雾塔（dtype 11）：每轮对 8 格内全部僵尸造成毒雾伤害
##
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.11 board
function minecraft:sunward/tower/calc_int
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.11 board
function minecraft:sunward/tower/calc_dmg
execute at @s as @e[tag=sunward.zombie,distance=..8] at @s run function minecraft:sunward/zombie/take_damage
execute at @s run particle minecraft:smoke ~ ~1 ~ 1.6 0.25 1.6 0.03 12 normal
execute at @s run particle minecraft:happy_villager ~ ~1 ~ 1.2 0.2 1.2 0.02 6 normal
execute at @s run playsound block.dispenser.launch player @a[team=sunward] ~ ~ ~ 0.45 0.7 1
