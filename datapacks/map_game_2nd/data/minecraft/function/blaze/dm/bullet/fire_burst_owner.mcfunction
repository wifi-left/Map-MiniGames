tag @a[tag=dm.victim,limit=1] add dm.victim.cur
damage @a[tag=dm.victim.cur,limit=1] 6 minecraft:explosion by @e[tag=dm.cur,limit=1] from @s
tag @a[tag=dm.victim.cur] remove dm.victim
tag @a[tag=dm.victim.cur] remove dm.victim.cur
execute if entity @a[tag=dm.victim] run function minecraft:blaze/dm/bullet/fire_burst_owner
