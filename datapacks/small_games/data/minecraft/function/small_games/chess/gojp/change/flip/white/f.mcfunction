##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 将当前对手棋子翻为白子并同步底层羊毛，继续沿方向 f 处理
setblock ~ ~ ~ white_stained_glass
setblock ~ 115 ~ white_wool
execute positioned ~-2 ~ ~-2 if block ~ ~ ~ black_stained_glass run function small_games/chess/gojp/change/flip/white/f
