##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tellraw @a[team=chestgame] ["§c§l人数不够！"]
title @a[team=chestgame] title ["§c§l游戏结束!"]
title @a[team=chestgame] subtitle ["§e出现错误"]
scoreboard players set chess.state state 2
function small_games/chess/go/cleanup_items
function minecraft:small_games/chess/over_all
