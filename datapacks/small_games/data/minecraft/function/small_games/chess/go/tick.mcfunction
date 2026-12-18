##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
execute if score chess.turn board matches 1 as @e[tag=chess.put.black] at @s run function small_games/chess/go/turntoblack
execute if score chess.turn board matches 2 as @e[tag=chess.put.white] at @s run function small_games/chess/go/turntowhite
execute if score chess.turn board matches 1 as @e[tag=chess.go.pass.black] at @s run function small_games/chess/go/pass/black
execute if score chess.turn board matches 2 as @e[tag=chess.go.pass.white] at @s run function small_games/chess/go/pass/white
kill @e[tag=chess.put.black]
kill @e[tag=chess.put.white]
kill @e[tag=chess.go.pass.black]
kill @e[tag=chess.go.pass.white]
tag @a[team=!chestgame] remove chess.black
tag @a[team=!chestgame] remove chess.white

function small_games/chess/go/cleanup_items
function small_games/chess/go/replenish
