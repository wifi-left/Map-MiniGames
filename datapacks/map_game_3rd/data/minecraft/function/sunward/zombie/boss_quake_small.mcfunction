##
## 阳光守卫战：小Boss 震地（对 7 格内全部装置造成 4 伤害）
##
execute at @s run particle minecraft:explosion ~ ~0.5 ~ 0.8 0.2 0.8 0.05 10 normal
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.8 0.2 0.8 0.03 12 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 0.8 1.3 0
scoreboard players set #sunward.dmg temp 4
execute at @s as @e[tag=sunward.device,distance=..7] at @s run function minecraft:sunward/tower/damage_taken
