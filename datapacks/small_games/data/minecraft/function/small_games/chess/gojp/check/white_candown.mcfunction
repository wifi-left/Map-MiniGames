##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 空格落子合法性检测：8 个方向中任一方向可夹住对手棋子则合法
scoreboard players set chess.tmp board 0
execute if score chess.tmp board matches 0 positioned ~2 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/a
execute if score chess.tmp board matches 0 positioned ~-2 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/b
execute if score chess.tmp board matches 0 positioned ~ ~ ~2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/c
execute if score chess.tmp board matches 0 positioned ~ ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/d
execute if score chess.tmp board matches 0 positioned ~2 ~ ~2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/e
execute if score chess.tmp board matches 0 positioned ~-2 ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/f
execute if score chess.tmp board matches 0 positioned ~-2 ~ ~2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/g
execute if score chess.tmp board matches 0 positioned ~2 ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/check/scan/white/h

execute if score chess.tmp board matches 1.. run setblock ~ ~ ~ glass
execute if score chess.tmp board matches 1.. run scoreboard players add chess.tmp.count board 1
execute if score chess.tmp board matches 0 run setblock ~ ~ ~ red_stained_glass
