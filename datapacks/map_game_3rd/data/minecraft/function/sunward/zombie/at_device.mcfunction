##
## 阳光守卫战：僵尸处理范围内的装置目标（执行者 = 僵尸 @s，目标装置已打标 sunward.z.tgt）
##
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
execute if score @s sunward.ztype matches 4 run return run function minecraft:sunward/zombie/explode_device
execute if score @s sunward.cd matches 1.. run return 0

# 按类型取对装置伤害（破障僵尸对屏障/装置 ×2）
scoreboard players set #sunward.base temp 0
execute if score @s sunward.ztype matches 1 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.1 board
execute if score @s sunward.ztype matches 2 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.2 board
execute if score @s sunward.ztype matches 3 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.3 board
execute if score @s sunward.ztype matches 5 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.5 board
execute if score @s sunward.ztype matches 6 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.6 board
execute if score @s sunward.ztype matches 7 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.7 board
execute if score @s sunward.ztype matches 8 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.8 board
execute if score @s sunward.ztype matches 9 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.9 board
execute if score @s sunward.ztype matches 10 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.10 board
execute if score @s sunward.ztype matches 11 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.11 board
execute if score @s sunward.ztype matches 12 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.12 board
execute if score @s sunward.ztype matches 13 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.13 board
execute if score @s sunward.ztype matches 14 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.14 board
execute if score @s sunward.ztype matches 15 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.15 board
execute if score @s sunward.ztype matches 16 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.16 board
execute if score @s sunward.ztype matches 17 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.17 board
execute if score @s sunward.ztype matches 18 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.18 board
execute if score @s sunward.ztype matches 19 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.19 board
execute if score @s sunward.ztype matches 20 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.20 board
execute if score @s sunward.ztype matches 21 run scoreboard players operation #sunward.base temp = sunward.zcfg.dmg.21 board
scoreboard players operation #sunward.dmg temp = #sunward.base temp
execute if score @s sunward.ztype matches 7 run scoreboard players operation #sunward.dmg temp *= sunward.c.2 board

# 攻击特效
execute at @s if score @s sunward.ztype matches 5 facing entity @e[tag=sunward.device,tag=sunward.z.tgt,limit=1] eyes run function minecraft:sunward/fx/beam_throw
execute at @s unless score @s sunward.ztype matches 5 facing entity @e[tag=sunward.device,tag=sunward.z.tgt,limit=1] eyes run function minecraft:sunward/fx/beam_melee
execute at @e[tag=sunward.device,tag=sunward.z.tgt,limit=1] run particle minecraft:sweep_attack ~ ~1.2 ~ 0 0 0 0 1 normal
execute at @e[tag=sunward.device,tag=sunward.z.tgt,limit=1] run particle minecraft:damage_indicator ~ ~1.2 ~ 0.25 0.25 0.25 0.02 4 normal

# 对装置结算伤害（装置毁坏时自动清理并奖励进攻方腐化能量）
execute as @e[tag=sunward.device,tag=sunward.z.tgt,limit=1] at @s run function minecraft:sunward/tower/damage_taken
tag @e[tag=sunward.z.tgt] remove sunward.z.tgt
function minecraft:sunward/zombie/set_attack_cd
execute at @s run playsound entity.zombie.attack_wooden_door player @a[tag=sunward] ~ ~ ~ 0.6 1.2 1
