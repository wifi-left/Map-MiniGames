# 蹴鞠：持球者射箭后清除弓/箭并标记为飞行中持球者（执行者=射手）
function minecraft:ballgame/cuju/bow/clear
effect clear @s glowing
tag @a[team=ballgame] remove cuju.shooter
tag @s add cuju.shooter
scoreboard players set cuju.tackle board 0
tag @a[team=ballgame] remove cuju.tackle.last
tag @a[team=ballgame] remove cuju.tackle.victim
title @s actionbar ["\u00a7e箭已射出！"]
execute at @s run playsound entity.arrow.shoot player @s ~ ~ ~ 1 1 1