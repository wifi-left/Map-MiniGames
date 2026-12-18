##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set chess.go.tmp.liberty board 0
function small_games/chess/go/move/black/flood_opp
execute if score chess.go.tmp.liberty board matches 0 run function small_games/chess/go/move/black/capture_resolve
execute if score chess.go.tmp.liberty board matches 1.. run function small_games/chess/go/move/black/restore_opp
