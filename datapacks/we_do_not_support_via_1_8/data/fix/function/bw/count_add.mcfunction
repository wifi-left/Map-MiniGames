##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 把执行者（物品实体）的数量累加到 temp
# 调用方需要先把 temp 清零，再用对应物品类型的选择器遍历调用：
#   execute as @e[type=item,distance=..3,nbt={Item:{id:"minecraft:iron_ingot"}}] run function fix:bw/count_add
execute store result score temp2 board run data get entity @s Item.count
scoreboard players operation temp board += temp2 board
