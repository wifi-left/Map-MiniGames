##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# scoreboard players
title @s[level=1..] actionbar ["\u00a7c冷却中..."]
execute as @s[level=1..] at @s run playsound block.chest.locked player @s ~ ~ ~ 1 2 1
execute as @s[level=1..] at @s run return 0
execute as @s[team=btw.play.a] at @s run function boatwars/gun/shoot
execute as @s[team=btw.play.b] at @s run function boatwars/gun/shoot
xp set @s 0 points
xp set @s 3 levels

