##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tellraw @a[team=chestgame] ["§6游戏结束！正在统计中..."]
scoreboard players set chess.go.score.black board 0
scoreboard players set chess.go.score.white board 0
function small_games/chess/go/score/scan_all
execute store result score chess.go.tmp.stones board run fill 81 120 62 67 120 48 air replace black_stained_glass
scoreboard players operation chess.go.score.black board += chess.go.tmp.stones board
execute store result score chess.go.tmp.stones board run fill 81 120 62 67 120 48 air replace white_stained_glass
scoreboard players operation chess.go.score.white board += chess.go.tmp.stones board
scoreboard players operation chess.go.score.diff board = chess.go.score.black board
scoreboard players operation chess.go.score.diff board -= chess.go.score.white board
tellraw @a[team=chestgame] ["§e黑：",{"score":{"name":"chess.go.score.black","objective":"board"}}," §f白：",{"score":{"name":"chess.go.score.white","objective":"board"}}," §7(白贴 7.5 目)"]
# 白贴 7.5 目：黑领先 >= 8 目胜，否则白胜
execute if score chess.state state matches 1 if score chess.go.score.diff board matches 8.. run function small_games/chess/go/win/black
execute if score chess.state state matches 1 if score chess.go.score.diff board matches ..7 run function small_games/chess/go/win/white
