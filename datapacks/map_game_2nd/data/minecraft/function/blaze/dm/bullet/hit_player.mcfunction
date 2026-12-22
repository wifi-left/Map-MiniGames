scoreboard players operation tmp.dm.owner board = @s blaze.dm.owner
execute as @a[team=blaze.team.a] if score @s blaze.dm.uid = tmp.dm.owner board run tag @s add dm.owner.cur
execute as @a[team=blaze.team.b] if score @s blaze.dm.uid = tmp.dm.owner board run tag @s add dm.owner.cur
execute as @a[tag=dm.owner.cur] at @e[tag=dm.cur,limit=1] run function minecraft:blaze/dm/bullet/damage_owner
execute unless entity @a[tag=dm.owner.cur] at @s run function minecraft:blaze/dm/bullet/damage_ownerless
tag @a[tag=dm.victim] remove dm.victim
tag @a[tag=dm.owner.cur] remove dm.owner.cur
execute unless entity @s[tag=dm.pierce] run tag @e[tag=dm.cur,limit=1] add dm.hit
