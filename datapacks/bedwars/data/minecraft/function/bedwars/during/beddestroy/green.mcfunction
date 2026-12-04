##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set bd.green state 0
execute as @a[scores={pickgreen=1..},team=bw.green] run tellraw @s ["§c你不能破坏自己的床！"]
execute as @a[scores={pickgreen=1..},team=bw.green] run function minecraft:bedwars/resets/beds/green
# execute as @a[scores={pickgreen=1..},team=bw.green] run setblock -236 31 1708 lime_bed[facing=east,part=head]
execute as @a[scores={pickgreen=1..},team=bw.green] run scoreboard players set bd.green state 1

# execute unless entity @a[scores={pickgreen=1..}] run setblock -237 31 1708 lime_bed[facing=east]
# execute unless entity @a[scores={pickgreen=1..}] run setblock -236 31 1708 lime_bed[facing=east,part=head]
# execute unless entity @a[scores={pickgreen=1..}] run scoreboard players set bd.green state 1

execute unless entity @a[scores={pickgreen=1..},team=bw.green] run tellraw @a[tag=bw.player] ["\n§f§l床被破坏了 > §a绿队的床§7被",{"selector":"@a[scores={pickgreen=1..}]"},"§7破坏了！\n"]
execute unless entity @a[scores={pickgreen=1..},team=bw.green] run execute as @a[scores={pickgreen=1..},tag=play.total] run function minecraft:small_games/total/win_score {score:1}

execute unless entity @a[scores={pickgreen=1..},team=bw.green] as @a[tag=bw.player] at @s run playsound entity.ender_dragon.growl player @s
execute unless entity @a[scores={pickgreen=1..},team=bw.green] run title @a[team=bw.green] title ["\u00a7c床已被破坏"]
execute unless entity @a[scores={pickgreen=1..},team=bw.green] run title @a[team=bw.green] subtitle ["\u00a7r你将无法重生！"]

# setblock -371 31 1710 yellow_bed[facing=west]
# setblock -372 31 1710 yellow_bed[facing=west,part=head]

# setblock -305 31 1642 red_bed[facing=north]
# setblock -305 31 1641 red_bed[facing=north,part=head]

# setblock -237 31 1708 lime_bed[facing=east]
# setblock -236 31 1708 lime_bed[facing=east,part=head]

# setblock -303 31 1776 blue_bed[facing=south]
# setblock -303 31 1777 blue_bed[facing=south,part=head]

# execute unless entity @a[scores={pickgreen=1..},team=bw.green] run scoreboard players reset §a绿§8　§r绿队:§a§l✓ bw.info
# execute unless entity @a[scores={pickgreen=1..},team=bw.green] run scoreboard players set §a绿§8　§r绿队:§e§l❁ bw.info 8
execute unless entity @a[scores={pickgreen=1..},team=bw.green] run function minecraft:bedwars/during/updateinfo/green
scoreboard players reset * pickgreen


