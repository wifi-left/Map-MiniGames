##
## 阳光守卫战：护盾僵尸每 5 秒恢复护盾（上限 20）
##
execute store result score #sunward.d.zspec temp run data get entity @s data.sunward.zspec
execute if score #sunward.d.zspec temp matches 1.. run scoreboard players remove #sunward.d.zspec temp 1
execute store result entity @s data.sunward.zspec int 1 run scoreboard players get #sunward.d.zspec temp
execute unless score #sunward.d.zspec temp matches 0 run return 0
data modify entity @s data.sunward.zspec set value 100
execute store result score #sunward.d.zshield temp run data get entity @s data.sunward.zshield
scoreboard players add #sunward.d.zshield temp 10
execute if score #sunward.d.zshield temp matches 21.. run scoreboard players set #sunward.d.zshield temp 20
execute store result entity @s data.sunward.zshield int 1 run scoreboard players get #sunward.d.zshield temp
execute at @s run particle minecraft:end_rod ~ ~1 ~ 0.3 0.3 0.3 0.02 6 normal
