##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 从落子点沿 8 个方向检查夹击并翻棋（执行位置需在棋盘层 y=120）
scoreboard players set chess.tmp board 0
execute positioned ~2 ~ ~ if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/check/scan/black/a
execute if score chess.tmp board matches 1.. positioned ~2 ~ ~ if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/change/flip/black/a
scoreboard players set chess.tmp board 0
execute positioned ~-2 ~ ~ if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/check/scan/black/b
execute if score chess.tmp board matches 1.. positioned ~-2 ~ ~ if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/change/flip/black/b
scoreboard players set chess.tmp board 0
execute positioned ~ ~ ~2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/check/scan/black/c
execute if score chess.tmp board matches 1.. positioned ~ ~ ~2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/change/flip/black/c
scoreboard players set chess.tmp board 0
execute positioned ~ ~ ~-2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/check/scan/black/d
execute if score chess.tmp board matches 1.. positioned ~ ~ ~-2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/change/flip/black/d
scoreboard players set chess.tmp board 0
execute positioned ~2 ~ ~2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/check/scan/black/e
execute if score chess.tmp board matches 1.. positioned ~2 ~ ~2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/change/flip/black/e
scoreboard players set chess.tmp board 0
execute positioned ~-2 ~ ~-2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/check/scan/black/f
execute if score chess.tmp board matches 1.. positioned ~-2 ~ ~-2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/change/flip/black/f
scoreboard players set chess.tmp board 0
execute positioned ~-2 ~ ~2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/check/scan/black/g
execute if score chess.tmp board matches 1.. positioned ~-2 ~ ~2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/change/flip/black/g
scoreboard players set chess.tmp board 0
execute positioned ~2 ~ ~-2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/check/scan/black/h
execute if score chess.tmp board matches 1.. positioned ~2 ~ ~-2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/change/flip/black/h
