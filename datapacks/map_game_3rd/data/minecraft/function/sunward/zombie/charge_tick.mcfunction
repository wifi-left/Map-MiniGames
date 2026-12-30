##
## 阳光守卫战：冲锋僵尸每 8 秒获得 3 秒冲刺加速（速度 ×1.5）
##
execute store result score #sunward.d.zspec temp run data get entity @s data.sunward.zspec
execute if score #sunward.d.zspec temp matches 1.. run scoreboard players remove #sunward.d.zspec temp 1
execute store result entity @s data.sunward.zspec int 1 run scoreboard players get #sunward.d.zspec temp
execute unless score #sunward.d.zspec temp matches 0 run return 0
data modify entity @s data.sunward.zspec set value 160
data modify entity @s data.sunward.zboost set value 60
execute at @s run particle minecraft:smoke ~ ~0.3 ~ 0.3 0.2 0.3 0.02 8 normal
execute at @s run playsound entity.zombie.infect player @a[team=sunward] ~ ~ ~ 0.7 1.6 0
