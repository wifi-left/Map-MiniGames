##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 围棋棋盘重置（保持现有 15×15 中央区域；外圈边框及其 y=115 不修改）
forceload add 82 47 66 63
fill 81 120 62 67 120 48 glass
fill 81 115 62 67 115 48 orange_wool
forceload remove 82 47 66 63
kill @e[tag=chess.put.black]
kill @e[tag=chess.put.white]
kill @e[tag=chess.go.pass.black]
kill @e[tag=chess.go.pass.white]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{chess_go:1}}}}]
scoreboard players set chess.go.ko board 0
scoreboard players set chess.go.ko.x board 0
scoreboard players set chess.go.ko.z board 0
scoreboard players set chess.go.pass.streak board 0
scoreboard players set blackcount board 1
scoreboard players set whitecount board 1
advancement revoke @a only chess/go_resign
