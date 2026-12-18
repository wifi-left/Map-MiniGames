##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 以落子格（y=115 数据层）为中心，按 4 条轴分别统计连续己方棋子数（每条轴双向，每方向最多 2 步），达到 3 判胜
scoreboard players set chess.boom.win board 0

# x 轴
scoreboard players set blackcount board 1
execute if block ~1 115 ~ black_wool run scoreboard players add blackcount board 1
execute if block ~1 115 ~ black_wool if block ~2 115 ~ black_wool run scoreboard players add blackcount board 1
execute if block ~-1 115 ~ black_wool run scoreboard players add blackcount board 1
execute if block ~-1 115 ~ black_wool if block ~-2 115 ~ black_wool run scoreboard players add blackcount board 1
execute if score blackcount board matches 3.. run scoreboard players set chess.boom.win board 1

# z 轴
scoreboard players set blackcount board 1
execute if block ~ 115 ~1 black_wool run scoreboard players add blackcount board 1
execute if block ~ 115 ~1 black_wool if block ~ 115 ~2 black_wool run scoreboard players add blackcount board 1
execute if block ~ 115 ~-1 black_wool run scoreboard players add blackcount board 1
execute if block ~ 115 ~-1 black_wool if block ~ 115 ~-2 black_wool run scoreboard players add blackcount board 1
execute if score blackcount board matches 3.. run scoreboard players set chess.boom.win board 1

# 斜线 (+x+z / -x-z)
scoreboard players set blackcount board 1
execute if block ~1 115 ~1 black_wool run scoreboard players add blackcount board 1
execute if block ~1 115 ~1 black_wool if block ~2 115 ~2 black_wool run scoreboard players add blackcount board 1
execute if block ~-1 115 ~-1 black_wool run scoreboard players add blackcount board 1
execute if block ~-1 115 ~-1 black_wool if block ~-2 115 ~-2 black_wool run scoreboard players add blackcount board 1
execute if score blackcount board matches 3.. run scoreboard players set chess.boom.win board 1

# 斜线 (+x-z / -x+z)
scoreboard players set blackcount board 1
execute if block ~1 115 ~-1 black_wool run scoreboard players add blackcount board 1
execute if block ~1 115 ~-1 black_wool if block ~2 115 ~-2 black_wool run scoreboard players add blackcount board 1
execute if block ~-1 115 ~1 black_wool run scoreboard players add blackcount board 1
execute if block ~-1 115 ~1 black_wool if block ~-2 115 ~2 black_wool run scoreboard players add blackcount board 1
execute if score blackcount board matches 3.. run scoreboard players set chess.boom.win board 1

execute if score chess.boom.win board matches 1.. run function small_games/chess/boom/action/takeover/black
