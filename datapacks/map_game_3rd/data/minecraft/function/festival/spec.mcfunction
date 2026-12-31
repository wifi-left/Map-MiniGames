##
## 节日游戏：对局中/结算中加入者转旁观
##
gamemode spectator @s
execute in minecraft:overworld run tp @s 27 28 -375 0 90
tellraw @s ["§c很抱歉，当前游戏已经开始。你将在下一轮进入游戏。"]
