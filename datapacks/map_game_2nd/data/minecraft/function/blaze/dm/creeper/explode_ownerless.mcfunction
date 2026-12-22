tag @a[tag=dm.victim,limit=1] add dm.victim.cur
damage @a[tag=dm.victim.cur,limit=1] 10 minecraft:explosion by @s
tag @a[tag=dm.victim.cur] remove dm.victim
tag @a[tag=dm.victim.cur] remove dm.victim.cur
execute if entity @a[tag=dm.victim] run function minecraft:blaze/dm/creeper/explode_ownerless
