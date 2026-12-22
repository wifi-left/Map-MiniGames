##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
gamemode spectator @s
tellraw @s ["§c很抱歉，当前游戏已经开始。你将在下一轮进入游戏。"]
# 滚球模式旁观者统一到观察区
execute if score ballgame.type board matches 2 run execute in overworld run tp @s 683 -50 -186 0 90
execute if score ballgame.type board matches 3 run execute in overworld run tp @s 985 -40 -173 0 90
execute if entity @s[tag=GLOBAL.SPEC] run function player:spec_mode/tip
