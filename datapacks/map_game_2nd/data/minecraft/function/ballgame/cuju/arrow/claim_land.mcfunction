# 蹴鞠：落地时补标为蹴鞠箭矢，并让持球者失去持弓
execute unless entity @a[team=ballgame,tag=cuju.holder] run kill @s
execute unless entity @a[team=ballgame,tag=cuju.holder] run return 0
tag @s add cuju.arrow
execute as @a[team=ballgame,tag=cuju.holder,distance=..30,sort=nearest,limit=1] at @s run function minecraft:ballgame/cuju/shoot