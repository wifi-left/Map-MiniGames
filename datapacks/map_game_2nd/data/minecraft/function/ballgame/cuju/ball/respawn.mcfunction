# 蹴鞠：兜底重新生成自由球（避免球权状态丢失）
function minecraft:ballgame/cuju/ball/clear
tag @a[team=ballgame] remove cuju.shooter
scoreboard players set cuju.tackle board 0
scoreboard players set cuju.lastteam board 0
tag @a[team=ballgame] remove cuju.tackle.last
tag @a[team=ballgame] remove cuju.tackle.victim
execute in overworld positioned 985 -54 -173 run function minecraft:ballgame/cuju/ball/spawn