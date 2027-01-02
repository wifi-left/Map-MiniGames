# 蹴鞠：新射出的箭矢入列（无持球者则视为杂箭清理）
execute unless entity @a[team=ballgame,tag=cuju.holder] run kill @s
execute unless entity @a[team=ballgame,tag=cuju.holder] run return 0
tag @s add cuju.arrow
execute as @a[team=ballgame,tag=cuju.holder,distance=..30,sort=nearest,limit=1] at @s run function minecraft:ballgame/cuju/shoot