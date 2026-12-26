##
## 阳光守卫战：护盾僵尸每 5 秒恢复护盾（上限 20）
##
execute if score @s sunward.zspec matches 1.. run scoreboard players remove @s sunward.zspec 1
execute unless score @s sunward.zspec matches 0 run return 0
scoreboard players set @s sunward.zspec 100
scoreboard players add @s sunward.zshield 10
execute if score @s sunward.zshield matches 21.. run scoreboard players set @s sunward.zshield 20
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.3 0.3 0.3 0.02 6 normal
