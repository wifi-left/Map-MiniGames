##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
setblock ~ ~ ~ lime_stained_glass
execute if block ~1 ~ ~ glass run scoreboard players set chess.go.tmp.liberty board 1
execute if block ~-1 ~ ~ glass run scoreboard players set chess.go.tmp.liberty board 1
execute if block ~ ~ ~1 glass run scoreboard players set chess.go.tmp.liberty board 1
execute if block ~ ~ ~-1 glass run scoreboard players set chess.go.tmp.liberty board 1
execute if score chess.go.tmp.liberty board matches 0 positioned ~1 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/go/move/white/flood_opp
execute if score chess.go.tmp.liberty board matches 0 positioned ~-1 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/go/move/white/flood_opp
execute if score chess.go.tmp.liberty board matches 0 positioned ~ ~ ~1 if block ~ ~ ~ black_stained_glass run function small_games/chess/go/move/white/flood_opp
execute if score chess.go.tmp.liberty board matches 0 positioned ~ ~ ~-1 if block ~ ~ ~ black_stained_glass run function small_games/chess/go/move/white/flood_opp
