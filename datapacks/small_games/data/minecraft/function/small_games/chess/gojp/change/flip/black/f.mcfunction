##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 将当前对手棋子翻为黑子并同步底层羊毛，继续沿方向 f 处理
setblock ~ ~ ~ black_stained_glass
setblock ~ 115 ~ black_wool
execute positioned ~-2 ~ ~-2 if block ~ ~ ~ white_stained_glass run function small_games/chess/gojp/change/flip/black/f
