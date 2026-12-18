##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 大棋盘（y=106 副本）从本次占领格按 4 条轴统计连续己方棋子数（3x3 棋盘每方向最多 2 步），达到 3 判胜

# x 轴
scoreboard players set whitecount board 1
execute if block ~1 106 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~1 106 ~ white_wool if block ~2 106 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~-1 106 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~-1 106 ~ white_wool if block ~-2 106 ~ white_wool run scoreboard players add whitecount board 1
execute if score chess.state state matches 1 if score whitecount board matches 3.. run function small_games/chess/boom/win/white

# z 轴
scoreboard players set whitecount board 1
execute if block ~ 106 ~1 white_wool run scoreboard players add whitecount board 1
execute if block ~ 106 ~1 white_wool if block ~ 106 ~2 white_wool run scoreboard players add whitecount board 1
execute if block ~ 106 ~-1 white_wool run scoreboard players add whitecount board 1
execute if block ~ 106 ~-1 white_wool if block ~ 106 ~-2 white_wool run scoreboard players add whitecount board 1
execute if score chess.state state matches 1 if score whitecount board matches 3.. run function small_games/chess/boom/win/white

# 斜线 (+x+z / -x-z)
scoreboard players set whitecount board 1
execute if block ~1 106 ~1 white_wool run scoreboard players add whitecount board 1
execute if block ~1 106 ~1 white_wool if block ~2 106 ~2 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 106 ~-1 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 106 ~-1 white_wool if block ~-2 106 ~-2 white_wool run scoreboard players add whitecount board 1
execute if score chess.state state matches 1 if score whitecount board matches 3.. run function small_games/chess/boom/win/white

# 斜线 (+x-z / -x+z)
scoreboard players set whitecount board 1
execute if block ~1 106 ~-1 white_wool run scoreboard players add whitecount board 1
execute if block ~1 106 ~-1 white_wool if block ~2 106 ~-2 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 106 ~1 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 106 ~1 white_wool if block ~-2 106 ~2 white_wool run scoreboard players add whitecount board 1
execute if score chess.state state matches 1 if score whitecount board matches 3.. run function small_games/chess/boom/win/white
