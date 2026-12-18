##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tellraw @a[team=chestgame] ["§0§l黑队§e停一手。"]
scoreboard players set chess.go.ko board 0
scoreboard players add chess.go.pass.streak board 1
execute if score chess.go.pass.streak board matches 2.. run function small_games/chess/go/check/final
execute if score chess.state state matches 1 run function small_games/chess/go/nextround
