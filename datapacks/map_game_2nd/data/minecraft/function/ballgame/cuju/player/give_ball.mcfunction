# 蹴鞠：把球权交给执行者（获得持弓与箭）
execute as @a[team=ballgame,tag=cuju.holder] run function minecraft:ballgame/cuju/player/take_ball
tag @s add cuju.holder
effect give @s glowing 1 0 true
tag @a[team=ballgame] remove cuju.shooter
function minecraft:ballgame/cuju/bow/give
scoreboard players set cuju.tackle board 0
scoreboard players set cuju.lastteam board 0
execute if entity @s[tag=ball.teama] run scoreboard players set cuju.lastteam board 1
execute if entity @s[tag=ball.teamb] run scoreboard players set cuju.lastteam board 2
tag @a[team=ballgame] remove cuju.tackle.last
tag @a[team=ballgame] remove cuju.tackle.victim