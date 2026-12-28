##
## 阳光守卫战：小Boss/大Boss 技能计时（执行者 = Boss 僵尸 @s）
## 每 5.75 秒（115 tick）触发一次震地；小Boss 对 7 格内装置 4 伤害，大Boss 对 9 格内装置 8 伤害并自回血 10
##
execute store result score #sunward.d.zspec temp run data get entity @s data.sunward.zspec
execute if score #sunward.d.zspec temp matches 1.. run scoreboard players remove #sunward.d.zspec temp 1
execute store result entity @s data.sunward.zspec int 1 run scoreboard players get #sunward.d.zspec temp
execute unless score #sunward.d.zspec temp matches 0 run return 0
data modify entity @s data.sunward.zspec set value 115
execute store result score #sunward.d.ztype temp run data get entity @s data.sunward.ztype
execute if score #sunward.d.ztype temp matches 10 run function minecraft:sunward/zombie/boss_quake_small
execute if score #sunward.d.ztype temp matches 11 run function minecraft:sunward/zombie/boss_quake_big
execute if score #sunward.d.ztype temp matches 20 run function minecraft:sunward/zombie/boss_quake_giant
execute if score #sunward.d.ztype temp matches 21 run function minecraft:sunward/zombie/boss_quake_disaster
