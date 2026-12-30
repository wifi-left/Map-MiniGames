##
## 阳光金库塔（dtype 15）：每 10 秒（随等级缩短）产出大量阳光
##
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.15 board
function minecraft:sunward/tower/calc_int
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.15 board
function minecraft:sunward/tower/calc_dmg
scoreboard players operation sunward.sun state += #sunward.dmg temp
execute at @s run particle minecraft:happy_villager ~ ~1.2 ~ 0.3 0.3 0.3 0.02 8 normal
execute at @s run particle minecraft:end_rod ~ ~1.0 ~ 0.2 0.2 0.2 0.02 4 normal
execute at @s run playsound block.note_block.pling player @a[team=sunward] ~ ~ ~ 0.6 2 0
