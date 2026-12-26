##
## 阳光守卫战：小Boss「巨像」震地（9 格内装置 6 伤害；每 2 次震地召唤 1 只小僵尸）
##
execute at @s run particle minecraft:explosion ~ ~0.5 ~ 0.9 0.2 0.9 0.05 14 normal
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.9 0.2 0.9 0.03 10 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 0.9 1.2 1
scoreboard players set #sunward.dmg temp 6
execute at @s as @e[tag=sunward.device,distance=..9] at @s run function minecraft:sunward/tower/damage_taken
scoreboard players add @s sunward.zspec2 1
execute if score @s sunward.zspec2 matches 2.. run scoreboard players set @s sunward.zspec2 0
execute if score @s sunward.zspec2 matches 0 run function minecraft:sunward/zombie/spawn_mini
