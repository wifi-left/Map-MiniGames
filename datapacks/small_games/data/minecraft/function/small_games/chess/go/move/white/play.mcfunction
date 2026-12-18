##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 围棋落子处理（执行位置在落子格 y=120，@s 为对应落子 marker）
execute store result score chess.go.tmp.x board run data get entity @s Pos[0]
execute store result score chess.go.tmp.z board run data get entity @s Pos[2]

# 劫争禁着点检查
execute if score chess.go.ko board matches 1 if score chess.go.tmp.x board = chess.go.ko.x board if score chess.go.tmp.z board = chess.go.ko.z board run function small_games/chess/go/move/white/ko_illegal
execute if score chess.go.ko board matches 1 if score chess.go.tmp.x board = chess.go.ko.x board if score chess.go.tmp.z board = chess.go.ko.z board run return 0

# 临时落子
setblock ~ ~ ~ white_stained_glass
setblock ~ 115 ~ white_wool
scoreboard players set chess.go.tmp.captured board 0

# 检查四个相邻方向的对手棋块是否被提
execute positioned ~1 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/go/move/white/capture_check
execute positioned ~-1 ~ ~ if block ~ ~ ~ black_stained_glass run function small_games/chess/go/move/white/capture_check
execute positioned ~ ~ ~1 if block ~ ~ ~ black_stained_glass run function small_games/chess/go/move/white/capture_check
execute positioned ~ ~ ~-1 if block ~ ~ ~ black_stained_glass run function small_games/chess/go/move/white/capture_check

# 检查己方棋块是否有气（禁自杀）
scoreboard players set chess.go.tmp.liberty board 0
function small_games/chess/go/move/white/check_own
function small_games/chess/go/move/white/restore_own
execute if score chess.go.tmp.liberty board matches 0 run function small_games/chess/go/move/white/suicide_illegal
execute if score chess.go.tmp.liberty board matches 0 run return 0

# 合法落子：结算停一手计数与劫争状态
scoreboard players set chess.go.ko board 0
scoreboard players set chess.go.pass.streak board 0
execute if score chess.go.tmp.captured board matches 1 run function small_games/chess/go/move/white/check_ko
execute if score chess.state state matches 1 run function small_games/chess/go/nextround
