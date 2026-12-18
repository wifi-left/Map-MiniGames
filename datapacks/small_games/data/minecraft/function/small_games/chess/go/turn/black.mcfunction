##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tellraw @a[team=chestgame] ["§6轮到§0§l黑队§6下棋了。"]
tellraw @a[tag=chess.black] ["§a轮到你下棋了。\n§7落子：用“落子”刷怪蛋点击空格；停一手：用“停一手”刷怪蛋点击棋盘边框；认输：长按使用“认输”道具。"]
execute as @a[tag=chess.black] at @s run playsound entity.experience_orb.pickup player @s
function small_games/chess/go/things/black
execute if score chess.go.ko board matches 1 run tellraw @a[tag=chess.black] ["§e注意：上一手形成劫争，本回合不能立即回提。"]
title @a[tag=chess.white] actionbar ["\u00a76\u00a7l你在\u00a7f\u00a7l白队。\u00a7c\u00a7l"]
title @a[tag=chess.black] actionbar ["\u00a76\u00a7l你在\u00a70\u00a7l黑队。\u00a7a\u00a7l该你下棋了。"]
