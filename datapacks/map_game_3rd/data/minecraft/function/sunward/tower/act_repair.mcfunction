##
## 阳光守卫战：修复装置（每 2.7 秒修复核心或 8 格内受损最近装置 2 血，按等级 ×1.5/×2.0）
## 执行者 = 装置 marker @s
##
scoreboard players operation @s sunward.cd = sunward.dcfg.int.6 board
function minecraft:sunward/tower/calc_int
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.6 board
function minecraft:sunward/tower/calc_dmg

# 核心在 12 格内且受损：优先修复核心
execute if entity @e[tag=sunward.core,distance=..12] unless score sunward.core.hp state >= sunward.core.max state run return run function minecraft:sunward/tower/heal_core

# 否则修复 8 格内受损的最近装置
tag @e[tag=sunward.device,tag=sunward.damaged] remove sunward.damaged
execute at @s as @e[tag=sunward.device,distance=..8] if score @s sunward.hp < @s sunward.maxhp run tag @s add sunward.damaged
execute unless entity @e[tag=sunward.device,tag=sunward.damaged] run return 0
execute at @s as @e[tag=sunward.device,tag=sunward.damaged,distance=..8,sort=nearest,limit=1] run function minecraft:sunward/tower/heal_device
tag @e[tag=sunward.device,tag=sunward.damaged] remove sunward.damaged
