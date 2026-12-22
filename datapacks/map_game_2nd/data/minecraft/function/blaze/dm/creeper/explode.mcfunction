tag @s add dm.cur
scoreboard players operation tmp.dm.owner board = @s blaze.dm.owner
execute as @a[team=blaze.team.a] if score @s blaze.dm.uid = tmp.dm.owner board run tag @s add dm.owner.cur
execute as @a[team=blaze.team.b] if score @s blaze.dm.uid = tmp.dm.owner board run tag @s add dm.owner.cur
tag @a[distance=..4,gamemode=adventure] add dm.victim
particle minecraft:explosion ~ ~ ~ 0 0 0 0 1 normal
particle minecraft:large_smoke ~ ~ ~ 0.6 0.6 0.6 0.03 25 normal
playsound entity.generic.explode player @a[distance=..16] ~ ~ ~ 1 0.8 1
execute as @a[tag=dm.owner.cur] at @e[tag=dm.cur,limit=1] run function minecraft:blaze/dm/creeper/explode_owner
execute unless entity @a[tag=dm.owner.cur] at @s run function minecraft:blaze/dm/creeper/explode_ownerless
tag @a[tag=dm.victim] remove dm.victim
tag @a[tag=dm.owner.cur] remove dm.owner.cur
kill @s
