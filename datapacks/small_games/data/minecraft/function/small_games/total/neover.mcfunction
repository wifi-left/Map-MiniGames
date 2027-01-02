##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tag @a remove total.win

execute if score merchant.minigame state matches 1 run function minecraft:small_games/total/vote/reset_single
execute if score merchant.minigame state matches 1 if entity @a[tag=merchant.alive,tag=!GLOBAL.SPEC] run return run function minecraft:merchant/during/small_game_over
execute if score merchant.state state matches 1..100 if entity @a[tag=play.total] run return 0
function minecraft:small_games/total/vote/reset_all
schedule clear small_games/total/wur/startgame/a
schedule clear small_games/total/wur/startgame/b
tellraw @a ["§b§l小游戏派对 §2游戏结束！"]
title @a[team=play.total] title ["§c游戏结束"]
title @a[team=play.total] subtitle ["§b意外结束了游戏"]
schedule clear minecraft:small_games/total/next_game
schedule clear minecraft:small_games/total/get_random_game
schedule function small_games/total/tp 5s
scoreboard players set gametotal state 2000
