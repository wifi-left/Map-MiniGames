##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set park.state state 0
tellraw @a ["§a[INFO] §b[Parkour Race] §d游戏结束！"]
gamemode adventure @a[team=play.parkour]
effect clear @a[team=play.parkour]
clear @a[team=play.parkour]
scoreboard players reset @a[team=play.parkour] park.x
scoreboard players reset @a[team=play.parkour] park.y
scoreboard players reset @a[team=play.parkour] park.z
execute in parkourworld run tp @a[team=play.parkour] 12 -41 299 0 0
team join wait.parkour @a[team=play.parkour]