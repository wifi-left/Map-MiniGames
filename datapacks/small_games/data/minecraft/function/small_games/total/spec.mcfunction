##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 

# 外层合集正在跑商贾且非嵌套小游戏：沿用商贾原中途加入规则（存活/旁观由商贾 spec 判定）
execute unless entity @s[tag=GLOBAL.SPEC] unless entity @s[tag=merchant.rejoin] unless score merchant.minigame state matches 1 if score merchant.state state matches 1..99 run return run function minecraft:merchant/spec
gamemode spectator @s

team join play.total @s
tag @s add play.total

scoreboard players operation @s globle.game = game.total globle.game

execute if score total.game_mode state matches 1 if score gametotal state matches 2 run return run function minecraft:small_games/total/wur/join_chose_game

tellraw @s ["§c抱歉！游戏已经开始了。您将在下一个小游戏加入！"]
tp @s @r[gamemode=!spectator,tag=play.total]