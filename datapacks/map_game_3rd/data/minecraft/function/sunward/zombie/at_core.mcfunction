##
## 阳光守卫战：僵尸到达核心攻击距离（执行者 = 僵尸 @s 在僵尸位置）
##
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
execute store result score #sunward.d.ztype temp run data get entity @s data.sunward.ztype
execute store result score #sunward.d.cd temp run data get entity @s data.sunward.cd
execute if score #sunward.d.ztype temp matches 4 run return run function minecraft:sunward/zombie/explode_core
execute if score #sunward.d.cd temp matches 1.. run return 0
scoreboard players set #sunward.base temp 0
execute if score #sunward.d.ztype temp matches 1 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.1 board
execute if score #sunward.d.ztype temp matches 2 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.2 board
execute if score #sunward.d.ztype temp matches 3 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.3 board
execute if score #sunward.d.ztype temp matches 5 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.5 board
execute if score #sunward.d.ztype temp matches 6 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.6 board
execute if score #sunward.d.ztype temp matches 7 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.7 board
execute if score #sunward.d.ztype temp matches 8 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.8 board
execute if score #sunward.d.ztype temp matches 9 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.9 board
execute if score #sunward.d.ztype temp matches 10 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.10 board
execute if score #sunward.d.ztype temp matches 11 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.11 board
execute if score #sunward.d.ztype temp matches 12 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.12 board
execute if score #sunward.d.ztype temp matches 13 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.13 board
execute if score #sunward.d.ztype temp matches 14 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.14 board
execute if score #sunward.d.ztype temp matches 15 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.15 board
execute if score #sunward.d.ztype temp matches 16 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.16 board
execute if score #sunward.d.ztype temp matches 17 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.17 board
execute if score #sunward.d.ztype temp matches 18 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.18 board
execute if score #sunward.d.ztype temp matches 19 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.19 board
execute if score #sunward.d.ztype temp matches 20 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.20 board
execute if score #sunward.d.ztype temp matches 21 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.21 board
scoreboard players operation #sunward.dmg temp = #sunward.base temp
execute at @s if score #sunward.d.ztype temp matches 5 facing entity @e[tag=sunward.core,limit=1] eyes run function minecraft:sunward/fx/beam_throw
execute at @s unless score #sunward.d.ztype temp matches 5 facing entity @e[tag=sunward.core,limit=1] eyes run function minecraft:sunward/fx/beam_melee
execute at @e[tag=sunward.core,limit=1] run particle minecraft:damage_indicator ~ ~1.5 ~ 0.3 0.3 0.3 0.03 6 normal
execute at @s run playsound entity.player.attack.strong player @a[team=sunward] ~ ~ ~ 0.6 1 1
function minecraft:sunward/core/damage
function minecraft:sunward/zombie/set_attack_cd
