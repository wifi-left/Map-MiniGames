##
## 阳光守卫战：腐蚀精英每 5.75 秒对 6 格内全部装置造成 4 伤害
##
execute if score @s sunward.zspec matches 1.. run scoreboard players remove @s sunward.zspec 1
execute unless score @s sunward.zspec matches 0 run return 0
scoreboard players set @s sunward.zspec 115
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.5 0.2 0.5 0.03 10 normal
execute at @s run particle minecraft:smoke ~ ~0.5 ~ 0.5 0.2 0.5 0.03 10 normal
execute at @s run playsound block.dispenser.launch player @a[team=sunward] ~ ~ ~ 0.7 0.7 1
scoreboard players set #sunward.dmg temp 4
execute at @s as @e[tag=sunward.device,distance=..6] at @s run function minecraft:sunward/tower/damage_taken
