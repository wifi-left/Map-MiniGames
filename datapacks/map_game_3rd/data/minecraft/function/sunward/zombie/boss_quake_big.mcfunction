##
## 阳光守卫战：大Boss 震地（对 9 格内全部装置造成 8 伤害，并自回血 10）
##
execute at @s run particle minecraft:explosion ~ ~0.5 ~ 0.9 0.2 0.9 0.05 16 normal
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.9 0.2 0.9 0.03 16 normal
execute at @s run particle minecraft:flame ~ ~0.5 ~ 0.9 0.2 0.9 0.03 16 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 1 0.8 0
scoreboard players set #sunward.dmg temp 8
execute at @s as @e[tag=sunward.device,distance=..9] at @s run function minecraft:sunward/tower/damage_taken
execute store result score #sunward.d.hp temp run data get entity @s data.sunward.hp
execute store result score #sunward.d.maxhp temp run data get entity @s data.sunward.maxhp
scoreboard players add #sunward.d.hp temp 10
execute if score #sunward.d.hp temp > #sunward.d.maxhp temp run scoreboard players operation #sunward.d.hp temp = #sunward.d.maxhp temp
execute store result entity @s data.sunward.hp int 1 run scoreboard players get #sunward.d.hp temp
execute if score #sunward.d.hp temp matches 1.. run function minecraft:sunward/zombie/refresh_name
