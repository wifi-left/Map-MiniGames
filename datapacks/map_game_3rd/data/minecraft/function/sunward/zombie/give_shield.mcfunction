##
## 阳光守卫战：牧师精英给单个僵尸增加 8 护盾（上限 20；执行者 = 目标僵尸 @s）
##
scoreboard players add @s sunward.zshield 8
execute if score @s sunward.zshield matches 21.. run scoreboard players set @s sunward.zshield 20
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.25 0.2 0.25 0.02 4 normal
