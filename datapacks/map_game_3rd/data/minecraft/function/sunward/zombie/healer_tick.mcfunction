##
## 阳光守卫战：治疗/召唤僵尸技能计时（执行者 = 僵尸 @s，每 tick 调用）
## - 每 2 秒（40 tick）治疗 6 格内最多 10 只僵尸 2 血
## - 每 4 次治疗（8 秒）召唤 1 只小僵尸
##
execute store result score #sunward.d.zspec temp run data get entity @s data.sunward.zspec
execute if score #sunward.d.zspec temp matches 1.. run scoreboard players remove #sunward.d.zspec temp 1
execute store result entity @s data.sunward.zspec int 1 run scoreboard players get #sunward.d.zspec temp
execute unless score #sunward.d.zspec temp matches 0 run return 0
data modify entity @s data.sunward.zspec set value 40
execute at @s as @e[tag=sunward.zombie,distance=..6,sort=nearest,limit=10] run function minecraft:sunward/zombie/heal_one
execute at @s run particle minecraft:heart ~ ~1 ~ 0.4 0.4 0.4 0.01 4 normal
execute store result score #sunward.d.zspec2 temp run data get entity @s data.sunward.zspec2
scoreboard players add #sunward.d.zspec2 temp 1
execute if score #sunward.d.zspec2 temp matches 4.. run scoreboard players set #sunward.d.zspec2 temp 0
execute store result entity @s data.sunward.zspec2 int 1 run scoreboard players get #sunward.d.zspec2 temp
execute if score #sunward.d.zspec2 temp matches 0 run function minecraft:sunward/zombie/spawn_mini
