##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tellraw @a[team=chestgame] ["§f§l白方§6§l胜利！"]
title @a[team=chestgame] title ["§c§l游戏结束!"]
title @a[team=chestgame] subtitle ["§f§l白方§6§l胜利！"]
title @a[team=chestgame,tag=chess.white] title ["§6你赢了！"]
scoreboard players set chess.state state 2
fill 81 120 62 67 120 48 glass
fill 81 115 62 67 115 48 orange_wool
function small_games/chess/go/cleanup_items
function minecraft:small_games/chess/over_all
