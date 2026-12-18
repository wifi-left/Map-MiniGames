##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set chess.go.score.region board 0
scoreboard players set chess.go.score.tb board 0
scoreboard players set chess.go.score.tw board 0
function small_games/chess/go/score/flood
execute if score chess.go.score.tb board matches 1 if score chess.go.score.tw board matches 0 run scoreboard players operation chess.go.score.black board += chess.go.score.region board
execute if score chess.go.score.tb board matches 0 if score chess.go.score.tw board matches 1 run scoreboard players operation chess.go.score.white board += chess.go.score.region board
