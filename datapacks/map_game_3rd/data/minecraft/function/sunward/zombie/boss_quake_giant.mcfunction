##
## 阳光守卫战：小Boss「巨像」震地（9 格内装置 6 伤害；每 2 次震地召唤 1 只小僵尸）
##
execute at @s run particle minecraft:explosion ~ ~0.5 ~ 0.9 0.2 0.9 0.05 14 normal
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.9 0.2 0.9 0.03 10 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 0.9 1.2 1
scoreboard players set #sunward.dmg temp 6
execute at @s as @e[tag=sunward.device,distance=..9] at @s run function minecraft:sunward/tower/damage_taken
execute store result score #sunward.d.zspec2 temp run data get entity @s data.sunward.zspec2
scoreboard players add #sunward.d.zspec2 temp 1
execute if score #sunward.d.zspec2 temp matches 2.. run scoreboard players set #sunward.d.zspec2 temp 0
execute store result entity @s data.sunward.zspec2 int 1 run scoreboard players get #sunward.d.zspec2 temp
execute if score #sunward.d.zspec2 temp matches 0 run function minecraft:sunward/zombie/spawn_mini
