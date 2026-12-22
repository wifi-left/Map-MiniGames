tellraw @a[team=ballgame] ["\u00a7c发球超时。\n\u00a7a现在每个人都可以踢球。"]
scoreboard players set ballgame.state state 1
scoreboard players set ball.time board 60
scoreboard players operation ball.time board *= ballgame.time state
scoreboard players add ball.time board 1
clear @a[team=ballgame] *[custom_data~{football_sword:true}]
tag @a remove ball.server
