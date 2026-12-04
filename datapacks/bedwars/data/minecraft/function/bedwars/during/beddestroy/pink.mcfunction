##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set bd.pink state 0
execute as @a[scores={pickpink=1..},team=bw.pink] run tellraw @s ["§c你不能破坏自己的床！"]
execute as @a[scores={pickpink=1..},team=bw.pink] run function minecraft:bedwars/resets/beds/pink
execute as @a[scores={pickpink=1..},team=bw.pink] run scoreboard players set bd.pink state 1

execute unless entity @a[scores={pickpink=1..},team=bw.pink] run tellraw @a[tag=bw.player] ["\n§f§l床被破坏了 > §d粉队的床§7被",{"selector":"@a[scores={pickpink=1..}]"},"§7破坏了！\n"]
execute unless entity @a[scores={pickpink=1..},team=bw.pink] run execute as @a[scores={pickpink=1..},tag=play.total] run function minecraft:small_games/total/win_score {score:1}
execute unless entity @a[scores={pickpink=1..},team=bw.pink] as @a[tag=bw.player] at @s run playsound entity.ender_dragon.growl player @s
execute unless entity @a[scores={pickpink=1..},team=bw.pink] run title @a[team=bw.pink] title ["\u00a7c床已被破坏"]
execute unless entity @a[scores={pickpink=1..},team=bw.pink] run title @a[team=bw.pink] subtitle ["\u00a7r你将无法重生！"]
execute unless entity @a[scores={pickpink=1..},team=bw.pink] run function minecraft:bedwars/during/updateinfo/pink

scoreboard players reset * pickpink
