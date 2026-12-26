##
## 阳光守卫战：冲锋僵尸每 8 秒获得 3 秒冲刺加速（速度 ×1.5）
##
execute if score @s sunward.zspec matches 1.. run scoreboard players remove @s sunward.zspec 1
execute unless score @s sunward.zspec matches 0 run return 0
scoreboard players set @s sunward.zspec 160
scoreboard players set @s sunward.zboost 60
execute at @s run particle minecraft:smoke ~ ~0.3 ~ 0.3 0.2 0.3 0.02 8 normal
execute at @s run playsound entity.zombie.infect player @a[team=sunward] ~ ~ ~ 0.7 1.6 1
