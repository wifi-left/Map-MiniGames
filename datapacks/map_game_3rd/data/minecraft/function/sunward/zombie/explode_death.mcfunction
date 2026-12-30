##
## 阳光守卫战：死亡爆破精英死亡时对 5 格内全部装置造成 14 伤害
##
scoreboard players set #sunward.dmg temp 14
execute at @s as @e[tag=sunward.device,distance=..5] at @s run function minecraft:sunward/tower/damage_taken
execute at @s run particle minecraft:explosion ~ ~0.5 ~ 0.2 0.2 0.2 0.1 20 normal
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.25 0.25 0.25 0.03 10 normal
execute at @s run particle minecraft:flame ~ ~0.5 ~ 0.25 0.25 0.25 0.03 10 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 1 1 0
