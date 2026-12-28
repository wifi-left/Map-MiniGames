##
## 阳光守卫战：牧师精英给单个僵尸增加 8 护盾（上限 20；执行者 = 目标僵尸 @s）
##
execute store result score #sunward.d.zshield temp run data get entity @s data.sunward.zshield
scoreboard players add #sunward.d.zshield temp 8
execute if score #sunward.d.zshield temp matches 21.. run scoreboard players set #sunward.d.zshield temp 20
execute store result entity @s data.sunward.zshield int 1 run scoreboard players get #sunward.d.zshield temp
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.25 0.2 0.25 0.02 4 normal
