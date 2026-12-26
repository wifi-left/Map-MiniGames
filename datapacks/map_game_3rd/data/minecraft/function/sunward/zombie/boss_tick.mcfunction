##
## 阳光守卫战：小Boss/大Boss 技能计时（执行者 = Boss 僵尸 @s）
## 每 5.75 秒（115 tick）触发一次震地；小Boss 对 7 格内装置 4 伤害，大Boss 对 9 格内装置 8 伤害并自回血 10
##
execute if score @s sunward.zspec matches 1.. run scoreboard players remove @s sunward.zspec 1
execute unless score @s sunward.zspec matches 0 run return 0
scoreboard players set @s sunward.zspec 115
execute if score @s sunward.ztype matches 10 run function minecraft:sunward/zombie/boss_quake_small
execute if score @s sunward.ztype matches 11 run function minecraft:sunward/zombie/boss_quake_big
execute if score @s sunward.ztype matches 20 run function minecraft:sunward/zombie/boss_quake_giant
execute if score @s sunward.ztype matches 21 run function minecraft:sunward/zombie/boss_quake_disaster
