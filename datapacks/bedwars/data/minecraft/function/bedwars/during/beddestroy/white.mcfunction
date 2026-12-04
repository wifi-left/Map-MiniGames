##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set bd.white state 0
execute as @a[scores={pickwhite=1..},team=bw.white] run tellraw @s ["§c你不能破坏自己的床！"]
execute as @a[scores={pickwhite=1..},team=bw.white] run function minecraft:bedwars/resets/beds/white
execute as @a[scores={pickwhite=1..},team=bw.white] run scoreboard players set bd.white state 1

execute unless entity @a[scores={pickwhite=1..},team=bw.white] run tellraw @a[tag=bw.player] ["\n§f§l床被破坏了 > §f白队的床§7被",{"selector":"@a[scores={pickwhite=1..}]"},"§7破坏了！\n"]
execute unless entity @a[scores={pickwhite=1..},team=bw.white] run execute as @a[scores={pickwhite=1..},tag=play.total] run function minecraft:small_games/total/win_score {score:1}
execute unless entity @a[scores={pickwhite=1..},team=bw.white] as @a[tag=bw.player] at @s run playsound entity.ender_dragon.growl player @s
execute unless entity @a[scores={pickwhite=1..},team=bw.white] run title @a[team=bw.white] title ["\u00a7c床已被破坏"]
execute unless entity @a[scores={pickwhite=1..},team=bw.white] run title @a[team=bw.white] subtitle ["\u00a7r你将无法重生！"]
execute unless entity @a[scores={pickwhite=1..},team=bw.white] run function minecraft:bedwars/during/updateinfo/white

scoreboard players reset * pickwhite
