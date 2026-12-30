##
## 阳光守卫战：召唤僵尸每 8 秒召唤一只普通僵尸
##
execute store result score #sunward.d.zspec temp run data get entity @s data.sunward.zspec
execute if score #sunward.d.zspec temp matches 1.. run scoreboard players remove #sunward.d.zspec temp 1
execute store result entity @s data.sunward.zspec int 1 run scoreboard players get #sunward.d.zspec temp
execute unless score #sunward.d.zspec temp matches 0 run return 0
data modify entity @s data.sunward.zspec set value 160
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.4 0.4 0.4 0.02 8 normal
execute at @s run playsound entity.zombie.infect player @a[team=sunward] ~ ~ ~ 0.8 1.2 0
function minecraft:sunward/zombie/spawn_normal
