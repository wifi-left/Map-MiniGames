# 蹴鞠：持球者中途离场，球回到初始点
tag @s remove cuju.holder
effect clear @s glowing
function minecraft:ballgame/cuju/bow/clear
scoreboard players set cuju.tackle board 0
tag @a remove cuju.tackle.last
tag @a remove cuju.tackle.victim
function minecraft:ballgame/cuju/ball/clear
execute in overworld positioned 985 -54 -173 run function minecraft:ballgame/cuju/ball/spawn