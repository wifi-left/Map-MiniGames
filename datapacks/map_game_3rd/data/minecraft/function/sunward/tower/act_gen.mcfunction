##
## 阳光守卫战：产能装置（每 5 秒 +11 阳光，按等级 ×1.5/×2.0）
## 执行者 = 装置 marker @s
##
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.1 board
function minecraft:sunward/tower/calc_dmg
scoreboard players operation sunward.sun state += #sunward.dmg temp
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.1 board
function minecraft:sunward/tower/calc_int
execute at @s run particle minecraft:happy_villager ~ ~1.2 ~ 0.3 0.3 0.3 0.02 6 normal
execute at @s run particle minecraft:end_rod ~ ~1.0 ~ 0.2 0.2 0.2 0.02 4 normal
