##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tellraw @a[team=chestgame] ["§c超时，游戏结束！"]
execute if score chess.state state matches 1 if score chess.turn board matches 1 run function small_games/chess/go/win/white
execute if score chess.state state matches 1 if score chess.turn board matches 2 run function small_games/chess/go/win/black
