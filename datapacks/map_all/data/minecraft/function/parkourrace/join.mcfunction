##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
gamemode adventure @s[gamemode=spectator]
gamemode adventure @s[gamemode=survival]
# 记录点与其它跑酷共用 park.*，加入时清空，初始位置为 12 -58 306
scoreboard players reset @s park.x
scoreboard players reset @s park.y
scoreboard players reset @s park.z
execute in parkourworld run tp @s 12 -41 299 0 0
team join wait.parkour
tellraw @a [{"selector":"@s"},"§d 加入了坑爹跑酷游戏。"]
clear @s