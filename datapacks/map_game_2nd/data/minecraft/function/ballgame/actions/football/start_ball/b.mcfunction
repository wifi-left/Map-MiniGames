function minecraft:ballgame/actions/football/save_serve_pos
clear @a[team=ballgame,gamemode=adventure] *[custom_data~{football_sword:true}]
tag @a remove ball.server
title @a[gamemode=adventure,team=ballgame] subtitle ["§a由§cB队伍§a发球！"]
tellraw @a[gamemode=adventure,team=ballgame] ["§a本次由§cB队伍§a发球！"]
execute at @s as @a[team=ballgame,gamemode=adventure,tag=ball.teamb,limit=1,sort=nearest] run tag @s add ball.sel
execute as @a[tag=ball.sel] run tag @s add ball.server
execute as @a[tag=ball.sel] run function minecraft:ballgame/actions/football/give_tools
execute at @s as @a[tag=ball.sel] run tp @s ^ ^ ^-3
execute at @s as @a[tag=ball.sel] run rotate @s ~ ~
title @a[tag=ball.sel] title ["§6请发球"]
title @a[tag=ball.sel] subtitle ["§e你该发球了"]
execute as @a[tag=ball.sel] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
scoreboard players set ball.serve board 2
tag @a remove ball.sel
scoreboard players set ball.time board 31
