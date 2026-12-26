##
## 破甲塔（dtype 9）：标记 12 格内最近僵尸，5 秒内受到伤害提高（dcfg.dmg.9 %）
##
execute at @s as @e[tag=sunward.zombie,distance=..12,sort=nearest,limit=1] run tag @s add sunward.z.hit
scoreboard players operation @s sunward.cd = sunward.dcfg.int.9 board
function minecraft:sunward/tower/calc_int
execute unless entity @e[tag=sunward.z.hit] run return 0
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.9 board
function minecraft:sunward/tower/calc_dmg
execute as @e[tag=sunward.z.hit,limit=1] run scoreboard players operation @s sunward.zvuln = #sunward.dmg temp
execute as @e[tag=sunward.z.hit,limit=1] run scoreboard players set @s sunward.zvulnt 100
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:crit ~ ~1 ~ 0.3 0.3 0.3 0.02 8 normal
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:damage_indicator ~ ~1.2 ~ 0.2 0.2 0.2 0.02 4 normal
execute at @s run playsound entity.player.attack.weak player @a[team=sunward] ~ ~ ~ 0.8 0.9 1
tag @e[tag=sunward.z.hit] remove sunward.z.hit
