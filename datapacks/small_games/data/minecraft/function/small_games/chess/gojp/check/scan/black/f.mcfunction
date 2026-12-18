##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 从当前对手棋子格沿方向 f 检查夹击（执行位置在棋盘层 y=120）
execute positioned ~-2 ~ ~-2 if block ~ ~ ~ black_stained_glass run scoreboard players set chess.tmp board 1
execute if score chess.tmp board matches 0 positioned ~-2 ~ ~-2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/check/scan/black/f
