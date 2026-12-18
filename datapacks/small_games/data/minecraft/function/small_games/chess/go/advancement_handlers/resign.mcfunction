##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
advancement revoke @s only chess/go_resign
execute unless score chess.state state matches 1 run return 0
execute unless score chest.type board matches 3 run return 0
execute unless entity @s[team=chestgame] run return 0
execute if score chess.state state matches 1 if entity @s[tag=chess.black] run tellraw @a[team=chestgame] ["§0§l黑队§c主动认输！"]
execute if score chess.state state matches 1 if entity @s[tag=chess.black] run function small_games/chess/go/win/white
execute if score chess.state state matches 1 if entity @s[tag=chess.white] run tellraw @a[team=chestgame] ["§f§l白队§c主动认输！"]
execute if score chess.state state matches 1 if entity @s[tag=chess.white] run function small_games/chess/go/win/black
