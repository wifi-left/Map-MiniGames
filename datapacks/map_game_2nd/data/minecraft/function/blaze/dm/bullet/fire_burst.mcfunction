particle minecraft:flame ~ ~ ~ 0.4 0.4 0.4 0.04 20 normal
particle minecraft:large_smoke ~ ~ ~ 0.3 0.3 0.3 0.03 12 normal
particle minecraft:explosion ~ ~ ~ 0 0 0 0 1 normal
playsound entity.generic.explode player @a[distance=..12] ~ ~ ~ 1 0.8 1
scoreboard players operation tmp.dm.owner board = @s blaze.dm.owner
execute as @a[team=blaze.team.a] if score @s blaze.dm.uid = tmp.dm.owner board run tag @s add dm.owner.cur
execute as @a[team=blaze.team.b] if score @s blaze.dm.uid = tmp.dm.owner board run tag @s add dm.owner.cur
tag @a[distance=..3,gamemode=adventure] add dm.victim
execute as @a[tag=dm.owner.cur] at @e[tag=dm.cur,limit=1] run function minecraft:blaze/dm/bullet/fire_burst_owner
execute unless entity @a[tag=dm.owner.cur] at @s run function minecraft:blaze/dm/bullet/fire_burst_ownerless
tag @a[tag=dm.victim] remove dm.victim
tag @a[tag=dm.owner.cur] remove dm.owner.cur
scoreboard players remove blaze.dm.bullets blaze.dm.count 1
kill @s
