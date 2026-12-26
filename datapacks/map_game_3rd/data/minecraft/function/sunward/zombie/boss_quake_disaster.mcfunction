##
## 阳光守卫战：大Boss「天灾巨兽」震地（10 格内装置 12 伤害 + 自回血 15；每 2 次震地召唤 2 只小僵尸）
##
execute at @s run particle minecraft:explosion ~ ~0.5 ~ 1.0 0.2 1.0 0.05 20 normal
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 1.0 0.2 1.0 0.03 16 normal
execute at @s run particle minecraft:flame ~ ~0.5 ~ 1.0 0.2 1.0 0.03 16 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 1.1 0.7 1
scoreboard players set #sunward.dmg temp 12
execute at @s as @e[tag=sunward.device,distance=..10] at @s run function minecraft:sunward/tower/damage_taken
scoreboard players add @s sunward.hp 15
execute if score @s sunward.hp > @s sunward.maxhp run scoreboard players operation @s sunward.hp = @s sunward.maxhp
execute if score @s sunward.hp matches 1.. run function minecraft:sunward/zombie/refresh_name
scoreboard players add @s sunward.zspec2 1
execute if score @s sunward.zspec2 matches 2.. run scoreboard players set @s sunward.zspec2 0
execute if score @s sunward.zspec2 matches 0 run function minecraft:sunward/zombie/spawn_mini
execute if score @s sunward.zspec2 matches 0 run function minecraft:sunward/zombie/spawn_mini
