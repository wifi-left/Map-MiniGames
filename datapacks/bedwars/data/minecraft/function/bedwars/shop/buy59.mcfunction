##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 追溯指针（显示名：追踪指南针 - 右键选择追踪对象）：2 个绿宝石
execute as @s at @s store result score @s bw.tmp.em run clear @s emerald 0
execute if score @s bw.tmp.em matches 2.. run clear @s emerald 2
execute if score @s bw.tmp.em matches 2.. run function minecraft:bedwars/item/give_track_select
execute if score @s bw.tmp.em matches 2.. run tellraw @s ["§a你购买了 §f追踪指南针 §7（右键选择要追踪的队伍）"]
execute unless score @s bw.tmp.em matches 2.. run tellraw @s ["§c你的资源不够买这个东西！"]
execute unless score @s bw.tmp.em matches 2.. run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 1 0 1
