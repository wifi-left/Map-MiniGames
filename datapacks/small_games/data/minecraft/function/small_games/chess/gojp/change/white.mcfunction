##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 从落子点沿 8 个方向检查夹击并翻棋（执行位置需在棋盘层 y=120）
scoreboard players set chess.tmp board 0
execute positioned ~2 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/a
execute if score chess.tmp board matches 1.. positioned ~2 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/change/flip/white/a
scoreboard players set chess.tmp board 0
execute positioned ~-2 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/b
execute if score chess.tmp board matches 1.. positioned ~-2 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/change/flip/white/b
scoreboard players set chess.tmp board 0
execute positioned ~ ~ ~2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/c
execute if score chess.tmp board matches 1.. positioned ~ ~ ~2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/change/flip/white/c
scoreboard players set chess.tmp board 0
execute positioned ~ ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/d
execute if score chess.tmp board matches 1.. positioned ~ ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/change/flip/white/d
scoreboard players set chess.tmp board 0
execute positioned ~2 ~ ~2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/e
execute if score chess.tmp board matches 1.. positioned ~2 ~ ~2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/change/flip/white/e
scoreboard players set chess.tmp board 0
execute positioned ~-2 ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/f
execute if score chess.tmp board matches 1.. positioned ~-2 ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/change/flip/white/f
scoreboard players set chess.tmp board 0
execute positioned ~-2 ~ ~2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/g
execute if score chess.tmp board matches 1.. positioned ~-2 ~ ~2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/change/flip/white/g
scoreboard players set chess.tmp board 0
execute positioned ~2 ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/h
execute if score chess.tmp board matches 1.. positioned ~2 ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/change/flip/white/h
