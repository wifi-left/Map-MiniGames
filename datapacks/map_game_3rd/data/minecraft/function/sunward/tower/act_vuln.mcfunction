##
## 破甲塔（dtype 9）：标记 12 格内最近僵尸，5 秒内受到伤害提高（dcfg.dmg.9 %）
##
execute at @s as @e[tag=sunward.zombie,distance=..12,sort=nearest,limit=1] run tag @s add sunward.z.hit
scoreboard players operation #sunward.d.cd temp = sunward.dcfg.int.9 board
function minecraft:sunward/tower/calc_int
execute unless entity @e[tag=sunward.z.hit] run return 0
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.9 board
function minecraft:sunward/tower/calc_dmg
execute at @s facing entity @e[tag=sunward.z.hit,limit=1] eyes run function minecraft:sunward/tower/face_target
execute store result entity @e[tag=sunward.z.hit,limit=1] data.sunward.zvuln int 1 run scoreboard players get #sunward.dmg temp
data modify entity @e[tag=sunward.z.hit,limit=1] data.sunward.zvulnt set value 100
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:crit ~ ~1 ~ 0.3 0.3 0.3 0.02 8 normal
execute at @e[tag=sunward.z.hit,limit=1] run particle minecraft:damage_indicator ~ ~1.2 ~ 0.2 0.2 0.2 0.02 4 normal
execute at @s run playsound entity.player.attack.weak player @a[team=sunward] ~ ~ ~ 0.8 0.9 0
tag @e[tag=sunward.z.hit] remove sunward.z.hit
