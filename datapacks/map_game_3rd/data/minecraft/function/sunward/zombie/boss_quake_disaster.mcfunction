##
## 阳光守卫战：大Boss「天灾巨兽」震地（10 格内装置 12 伤害 + 自回血 15；每 2 次震地召唤 2 只小僵尸）
##
execute at @s run particle minecraft:explosion ~ ~0.5 ~ 1.0 0.2 1.0 0.05 20 normal
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 1.0 0.2 1.0 0.03 16 normal
execute at @s run particle minecraft:flame ~ ~0.5 ~ 1.0 0.2 1.0 0.03 16 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 1.1 0.7 1
scoreboard players set #sunward.dmg temp 12
execute at @s as @e[tag=sunward.device,distance=..10] at @s run function minecraft:sunward/tower/damage_taken
execute store result score #sunward.d.hp temp run data get entity @s data.sunward.hp
execute store result score #sunward.d.maxhp temp run data get entity @s data.sunward.maxhp
scoreboard players add #sunward.d.hp temp 15
execute if score #sunward.d.hp temp > #sunward.d.maxhp temp run scoreboard players operation #sunward.d.hp temp = #sunward.d.maxhp temp
execute store result entity @s data.sunward.hp int 1 run scoreboard players get #sunward.d.hp temp
execute if score #sunward.d.hp temp matches 1.. run function minecraft:sunward/zombie/refresh_name
execute store result score #sunward.d.zspec2 temp run data get entity @s data.sunward.zspec2
scoreboard players add #sunward.d.zspec2 temp 1
execute if score #sunward.d.zspec2 temp matches 2.. run scoreboard players set #sunward.d.zspec2 temp 0
execute store result entity @s data.sunward.zspec2 int 1 run scoreboard players get #sunward.d.zspec2 temp
execute if score #sunward.d.zspec2 temp matches 0 run function minecraft:sunward/zombie/spawn_mini
execute if score #sunward.d.zspec2 temp matches 0 run function minecraft:sunward/zombie/spawn_mini
