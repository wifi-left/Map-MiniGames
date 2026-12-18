##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 以落子格（y=115 数据层）为中心，按 4 条轴分别统计连续己方棋子数（每条轴双向，每方向最多 4 步），达到 5 判胜

# x 轴
scoreboard players set whitecount board 1
execute if block ~1 115 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~1 115 ~ white_wool if block ~2 115 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~1 115 ~ white_wool if block ~2 115 ~ white_wool if block ~3 115 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~1 115 ~ white_wool if block ~2 115 ~ white_wool if block ~3 115 ~ white_wool if block ~4 115 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~ white_wool if block ~-2 115 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~ white_wool if block ~-2 115 ~ white_wool if block ~-3 115 ~ white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~ white_wool if block ~-2 115 ~ white_wool if block ~-3 115 ~ white_wool if block ~-4 115 ~ white_wool run scoreboard players add whitecount board 1
execute if score chess.state state matches 1 if score whitecount board matches 5.. run function small_games/chess/five/win/white

# z 轴
scoreboard players set whitecount board 1
execute if block ~ 115 ~1 white_wool run scoreboard players add whitecount board 1
execute if block ~ 115 ~1 white_wool if block ~ 115 ~2 white_wool run scoreboard players add whitecount board 1
execute if block ~ 115 ~1 white_wool if block ~ 115 ~2 white_wool if block ~ 115 ~3 white_wool run scoreboard players add whitecount board 1
execute if block ~ 115 ~1 white_wool if block ~ 115 ~2 white_wool if block ~ 115 ~3 white_wool if block ~ 115 ~4 white_wool run scoreboard players add whitecount board 1
execute if block ~ 115 ~-1 white_wool run scoreboard players add whitecount board 1
execute if block ~ 115 ~-1 white_wool if block ~ 115 ~-2 white_wool run scoreboard players add whitecount board 1
execute if block ~ 115 ~-1 white_wool if block ~ 115 ~-2 white_wool if block ~ 115 ~-3 white_wool run scoreboard players add whitecount board 1
execute if block ~ 115 ~-1 white_wool if block ~ 115 ~-2 white_wool if block ~ 115 ~-3 white_wool if block ~ 115 ~-4 white_wool run scoreboard players add whitecount board 1
execute if score chess.state state matches 1 if score whitecount board matches 5.. run function small_games/chess/five/win/white

# 斜线 (+x+z / -x-z)
scoreboard players set whitecount board 1
execute if block ~1 115 ~1 white_wool run scoreboard players add whitecount board 1
execute if block ~1 115 ~1 white_wool if block ~2 115 ~2 white_wool run scoreboard players add whitecount board 1
execute if block ~1 115 ~1 white_wool if block ~2 115 ~2 white_wool if block ~3 115 ~3 white_wool run scoreboard players add whitecount board 1
execute if block ~1 115 ~1 white_wool if block ~2 115 ~2 white_wool if block ~3 115 ~3 white_wool if block ~4 115 ~4 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~-1 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~-1 white_wool if block ~-2 115 ~-2 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~-1 white_wool if block ~-2 115 ~-2 white_wool if block ~-3 115 ~-3 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~-1 white_wool if block ~-2 115 ~-2 white_wool if block ~-3 115 ~-3 white_wool if block ~-4 115 ~-4 white_wool run scoreboard players add whitecount board 1
execute if score chess.state state matches 1 if score whitecount board matches 5.. run function small_games/chess/five/win/white

# 斜线 (+x-z / -x+z)
scoreboard players set whitecount board 1
execute if block ~1 115 ~-1 white_wool run scoreboard players add whitecount board 1
execute if block ~1 115 ~-1 white_wool if block ~2 115 ~-2 white_wool run scoreboard players add whitecount board 1
execute if block ~1 115 ~-1 white_wool if block ~2 115 ~-2 white_wool if block ~3 115 ~-3 white_wool run scoreboard players add whitecount board 1
execute if block ~1 115 ~-1 white_wool if block ~2 115 ~-2 white_wool if block ~3 115 ~-3 white_wool if block ~4 115 ~-4 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~1 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~1 white_wool if block ~-2 115 ~2 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~1 white_wool if block ~-2 115 ~2 white_wool if block ~-3 115 ~3 white_wool run scoreboard players add whitecount board 1
execute if block ~-1 115 ~1 white_wool if block ~-2 115 ~2 white_wool if block ~-3 115 ~3 white_wool if block ~-4 115 ~4 white_wool run scoreboard players add whitecount board 1
execute if score chess.state state matches 1 if score whitecount board matches 5.. run function small_games/chess/five/win/white
