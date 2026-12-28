##
## 阳光守卫战：按装置等级缩放施法间隔（读取 @s data.sunward.lvl，输入/输出 #sunward.d.cd temp）
## Lv1 不变；Lv2 = ceil(cd×3/4)；Lv3 = ceil(cd×1/2)
##
execute store result score #sunward.d.lvl temp run data get entity @s data.sunward.lvl
execute if score #sunward.d.lvl temp matches 2 run scoreboard players operation #sunward.d.cd temp *= sunward.c.3 board
execute if score #sunward.d.lvl temp matches 2 run scoreboard players add #sunward.d.cd temp 3
execute if score #sunward.d.lvl temp matches 2 run scoreboard players operation #sunward.d.cd temp /= sunward.c.4 board
execute if score #sunward.d.lvl temp matches 3 run scoreboard players add #sunward.d.cd temp 1
execute if score #sunward.d.lvl temp matches 3 run scoreboard players operation #sunward.d.cd temp /= sunward.c.2 board
execute store result entity @s data.sunward.cd int 1 run scoreboard players get #sunward.d.cd temp
