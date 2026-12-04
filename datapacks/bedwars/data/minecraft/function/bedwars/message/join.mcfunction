##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"bedwars",join:"function bedwars/message/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0
title @s reset
tag @s remove bw.play

tellraw @a ["§a§l[MESSAGE] ",{"selector":"@s"},"§7 加入了 §9§l起床战争 Bedwars§7 ."]
execute in overworld run tp @s -302 125 1710 0 0
execute if score bw.state state matches 1.. run function bedwars/message/spec
execute if score bw.state state matches ..-1 run tellraw @s ["\n§e您已加入队列。\n"]
execute if score bw.state state matches -1 run gamemode spectator @s
team join bw.wait @s
execute as @s[tag=GLOBAL.SPEC] run function player:spec_mode/tip
scoreboard players reset @s bw.team

clear @s
effect clear @s

scoreboard players reset @s bw.tmp.ir
scoreboard players reset @s bw.tmp.gd
scoreboard players reset @s bw.tmp.dm
scoreboard players reset @s bw.tmp.em
scoreboard players reset @s bw.axe
scoreboard players reset @s bw.pickaxe
scoreboard players reset @s bw.armor
scoreboard players reset @s pickblue
scoreboard players reset @s pickgreen
scoreboard players reset @s pickred
scoreboard players reset @s pickyellow
scoreboard players reset @s pickorange
scoreboard players reset @s pickblack
scoreboard players reset @s pickwhite
scoreboard players reset @s pickpink
tag @s remove bw.attack
tag @s remove bw.armor
tag @s remove bw.speed
tag @s remove bw.jump
tag @s remove bw.fasti
tag @s remove bw.fastii
tag @s remove bw.shears
execute as @s run function player:empty_enderchest
execute as @s run function player:full_health