##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# execute if entity @a[team=play.snow,tag=play.total] run function minecraft:small_games/total/next_game_trigger

scoreboard players set hide.state state 0
# title @a[team=hide.play.ani] title ["\u00a7cGAMEOVER!"]
# title @a[team=hide.play.hun] title ["\u00a7cGAMEOVER!"]
title @a[team=hide.wait] title ["\u00a7cGAMEOVER!"]
bossbar set minecraft:hideseek players
# 清理本局地图区域内的假方块实体（此时玩家还在地图里，区块是加载的）
function hideseek/starting/reset

execute as @a[team=hide.wait] run function hideseek/join
execute as @a[team=hide.play.hun] run function hideseek/join
execute as @a[team=hide.play.ani] run function hideseek/join
gamemode adventure @a[team=hide.wait]

execute if entity @a[team=hide.wait,tag=play.total] run function minecraft:small_games/total/next_game_trigger