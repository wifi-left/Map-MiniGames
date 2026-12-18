##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
setblock ~ ~ ~ lime_stained_glass
scoreboard players add chess.go.score.region board 1
execute if block ~1 ~ ~ black_stained_glass run scoreboard players set chess.go.score.tb board 1
execute if block ~1 ~ ~ white_stained_glass run scoreboard players set chess.go.score.tw board 1
execute if block ~-1 ~ ~ black_stained_glass run scoreboard players set chess.go.score.tb board 1
execute if block ~-1 ~ ~ white_stained_glass run scoreboard players set chess.go.score.tw board 1
execute if block ~ ~ ~1 black_stained_glass run scoreboard players set chess.go.score.tb board 1
execute if block ~ ~ ~1 white_stained_glass run scoreboard players set chess.go.score.tw board 1
execute if block ~ ~ ~-1 black_stained_glass run scoreboard players set chess.go.score.tb board 1
execute if block ~ ~ ~-1 white_stained_glass run scoreboard players set chess.go.score.tw board 1
execute positioned ~1 ~ ~ if block ~ ~ ~ glass run function small_games/chess/go/score/flood
execute positioned ~-1 ~ ~ if block ~ ~ ~ glass run function small_games/chess/go/score/flood
execute positioned ~ ~ ~1 if block ~ ~ ~ glass run function small_games/chess/go/score/flood
execute positioned ~ ~ ~-1 if block ~ ~ ~ glass run function small_games/chess/go/score/flood
