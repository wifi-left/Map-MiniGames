##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
execute if block ~1 ~ ~ white_stained_glass run return 0
execute if block ~-1 ~ ~ white_stained_glass run return 0
execute if block ~ ~ ~1 white_stained_glass run return 0
execute if block ~ ~ ~-1 white_stained_glass run return 0
scoreboard players set chess.go.tmp.empties board 0
execute if block ~1 ~ ~ glass run scoreboard players add chess.go.tmp.empties board 1
execute if block ~-1 ~ ~ glass run scoreboard players add chess.go.tmp.empties board 1
execute if block ~ ~ ~1 glass run scoreboard players add chess.go.tmp.empties board 1
execute if block ~ ~ ~-1 glass run scoreboard players add chess.go.tmp.empties board 1
execute unless score chess.go.tmp.empties board matches 1 run return 0
# 唯一的气即为劫争禁着点
execute if block ~1 ~ ~ glass run scoreboard players operation chess.go.ko.x board = chess.go.tmp.x board
execute if block ~1 ~ ~ glass run scoreboard players add chess.go.ko.x board 1
execute if block ~1 ~ ~ glass run scoreboard players operation chess.go.ko.z board = chess.go.tmp.z board
execute if block ~-1 ~ ~ glass run scoreboard players operation chess.go.ko.x board = chess.go.tmp.x board
execute if block ~-1 ~ ~ glass run scoreboard players remove chess.go.ko.x board 1
execute if block ~-1 ~ ~ glass run scoreboard players operation chess.go.ko.z board = chess.go.tmp.z board
execute if block ~ ~ ~1 glass run scoreboard players operation chess.go.ko.x board = chess.go.tmp.x board
execute if block ~ ~ ~1 glass run scoreboard players operation chess.go.ko.z board = chess.go.tmp.z board
execute if block ~ ~ ~1 glass run scoreboard players add chess.go.ko.z board 1
execute if block ~ ~ ~-1 glass run scoreboard players operation chess.go.ko.x board = chess.go.tmp.x board
execute if block ~ ~ ~-1 glass run scoreboard players operation chess.go.ko.z board = chess.go.tmp.z board
execute if block ~ ~ ~-1 glass run scoreboard players remove chess.go.ko.z board 1
scoreboard players set chess.go.ko board 1
