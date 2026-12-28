##
## 阳光守卫战：治疗单个僵尸 2 点生命（不超过上限；执行者 = 被治疗僵尸 @s）
##
execute store result score #sunward.d.hp temp run data get entity @s data.sunward.hp
execute store result score #sunward.d.maxhp temp run data get entity @s data.sunward.maxhp
execute if score #sunward.d.hp temp < #sunward.d.maxhp temp run scoreboard players add #sunward.d.hp temp 2
execute if score #sunward.d.hp temp > #sunward.d.maxhp temp run scoreboard players operation #sunward.d.hp temp = #sunward.d.maxhp temp
execute store result entity @s data.sunward.hp int 1 run scoreboard players get #sunward.d.hp temp
execute if score #sunward.d.hp temp <= #sunward.d.maxhp temp run function minecraft:sunward/zombie/refresh_name
execute at @s run particle minecraft:heart ~ ~1.2 ~ 0.25 0.25 0.25 0.02 2 normal
