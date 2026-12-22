tellraw @a[team=ballgame] ["\u00a7a已经发球。现在你可以抢球了。"]
scoreboard players set ballgame.state state 1
scoreboard players set ball.time board 60
scoreboard players operation ball.time board *= ballgame.time state
scoreboard players add ball.time board 1
execute as @a[team=ballgame] run function minecraft:ballgame/actions/football/give_rush
execute as @a[team=ballgame] run function minecraft:ballgame/actions/football/give_jump
clear @a[team=ballgame] *[custom_data~{football_sword:true}]
tag @a remove ball.server
