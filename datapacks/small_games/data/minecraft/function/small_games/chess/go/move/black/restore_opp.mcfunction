##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
setblock ~ ~ ~ white_stained_glass
execute positioned ~1 ~ ~ if block ~ ~ ~ lime_stained_glass run function small_games/chess/go/move/black/restore_opp
execute positioned ~-1 ~ ~ if block ~ ~ ~ lime_stained_glass run function small_games/chess/go/move/black/restore_opp
execute positioned ~ ~ ~1 if block ~ ~ ~ lime_stained_glass run function small_games/chess/go/move/black/restore_opp
execute positioned ~ ~ ~-1 if block ~ ~ ~ lime_stained_glass run function small_games/chess/go/move/black/restore_opp
