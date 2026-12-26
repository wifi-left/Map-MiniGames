##
## 群体修复塔（dtype 16）：每 2.7 秒修复 8 格内所有受损装置及 12 格内核心
##
scoreboard players operation @s sunward.cd = sunward.dcfg.int.16 board
function minecraft:sunward/tower/calc_int
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.16 board
function minecraft:sunward/tower/calc_dmg
execute if entity @e[tag=sunward.core,distance=..12] unless score sunward.core.hp state >= sunward.core.max state run function minecraft:sunward/tower/heal_core
execute at @s as @e[tag=sunward.device,distance=..8] if score @s sunward.hp < @s sunward.maxhp run function minecraft:sunward/tower/heal_device
