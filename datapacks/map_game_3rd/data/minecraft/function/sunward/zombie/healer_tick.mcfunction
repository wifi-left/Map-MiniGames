##
## 阳光守卫战：治疗/召唤僵尸技能计时（执行者 = 僵尸 @s，每 tick 调用）
## - 每 2 秒（40 tick）治疗 6 格内最多 10 只僵尸 2 血
## - 每 4 次治疗（8 秒）召唤 1 只小僵尸
##
execute if score @s sunward.zspec matches 1.. run scoreboard players remove @s sunward.zspec 1
execute unless score @s sunward.zspec matches 0 run return 0
scoreboard players set @s sunward.zspec 40
execute at @s as @e[tag=sunward.zombie,distance=..6,sort=nearest,limit=10] run function minecraft:sunward/zombie/heal_one
execute at @s run particle minecraft:heart ~ ~1 ~ 0.4 0.4 0.4 0.01 4 normal
scoreboard players add @s sunward.zspec2 1
execute if score @s sunward.zspec2 matches 4.. run scoreboard players set @s sunward.zspec2 0
execute if score @s sunward.zspec2 matches 0 run function minecraft:sunward/zombie/spawn_mini
