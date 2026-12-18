##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
setblock ~ ~ ~ glass
setblock ~ 115 ~ orange_wool
scoreboard players add chess.go.tmp.captured board 1
execute positioned ~1 ~ ~ if block ~ ~ ~ lime_stained_glass run function small_games/chess/go/move/black/capture_resolve
execute positioned ~-1 ~ ~ if block ~ ~ ~ lime_stained_glass run function small_games/chess/go/move/black/capture_resolve
execute positioned ~ ~ ~1 if block ~ ~ ~ lime_stained_glass run function small_games/chess/go/move/black/capture_resolve
execute positioned ~ ~ ~-1 if block ~ ~ ~ lime_stained_glass run function small_games/chess/go/move/black/capture_resolve
