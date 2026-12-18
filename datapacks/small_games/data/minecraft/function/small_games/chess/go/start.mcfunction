##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
kill @e[tag=chess.put.white]
kill @e[tag=chess.put.black]
kill @e[tag=chess.go.pass.white]
kill @e[tag=chess.go.pass.black]
function small_games/chess/go/reset
scoreboard players set chess.state state 1
scoreboard players set chess.turn board 0
tag @a remove chess.white
tag @a remove chess.black
tag @a remove chest.white
tag @a remove chest.black
tag @a[team=chestgame,gamemode=adventure] add chess.ranteam
scoreboard players set rand board 1
execute as @a[tag=chess.ranteam] run function small_games/chess/go/random_team
tag @a[tag=chess.ranteam] remove chess.ranteam
tp @a[team=chestgame,gamemode=adventure] 74 121 55 0 0
tp @a[team=chestgame,gamemode=adventure,tag=chess.black] 85 121 55 90 0
tp @a[team=chestgame,gamemode=adventure,tag=chess.white] 63 121 55 -90 0
function small_games/chess/go/cleanup_items
title @a[team=chestgame,gamemode=adventure] title ["§e§l游戏开始！"]
title @a[team=chestgame,gamemode=adventure] subtitle ["§a游戏：§d围棋！"]
scoreboard players set rand board 0
tellraw @a[tag=chess.black] ["\n§7    你在： §0§l黑队\n§a    队友：",{"selector":"@a[tag=chess.black]"},"\n§c    对手：",{"selector":"@a[tag=chess.white]"},"\n"]
tellraw @a[tag=chess.white] ["\n§7    你在： §f§l白队\n§a    队友：",{"selector":"@a[tag=chess.white]"},"\n§c    对手：",{"selector":"@a[tag=chess.black]"},"\n"]
function small_games/chess/go/nextround
# 黑先
execute as @a[team=chestgame] run function minecraft:small_games/chess/go/introduce
