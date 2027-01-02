function minecraft:ballgame/ball/kill_ball
execute if score ballgame.type board matches 3 run function minecraft:ballgame/cuju/cleanup/all
execute if score ballgame.type board matches 2 run function minecraft:ballgame/bowls/cleanup/all
scoreboard players set ballgame.state state 100
gamemode spectator @a[team=ballgame,gamemode=!creative]
schedule function minecraft:ballgame/over/tp 5s replace
tag @a[team=ballgame] remove ball.teama
tag @a[team=ballgame] remove ball.teamb