tag @s add dm.cur
execute if entity @s[tag=dm.spd.slow] run tp @s ^ ^ ^0.25
execute if entity @s[tag=dm.spd.normal] run tp @s ^ ^ ^0.5
execute if entity @s[tag=dm.spd.fast] run tp @s ^ ^ ^0.85
execute if entity @s[tag=dm.spd.vfast] run tp @s ^ ^ ^0.95
scoreboard players remove @s blaze.dm.life 1
execute if entity @s if score @s blaze.dm.life matches ..0 run function minecraft:blaze/dm/bullet/impact
execute if entity @s unless block ~ ~ ~ #minecraft:replaceable run function minecraft:blaze/dm/bullet/impact
execute if entity @s if entity @s[tag=dm.pierce,tag=dm.team.a] positioned ~-1.0 ~-1.0 ~-1.0 run tag @a[team=blaze.team.b,dx=2.0,dy=2.0,dz=2.0,gamemode=adventure,limit=1,sort=nearest] add dm.victim
execute if entity @s if entity @s[tag=dm.pierce,tag=dm.team.b] positioned ~-1.0 ~-1.0 ~-1.0 run tag @a[team=blaze.team.a,dx=2.0,dy=2.0,dz=2.0,gamemode=adventure,limit=1,sort=nearest] add dm.victim
execute if entity @s if entity @s[tag=dm.team.a] unless entity @s[tag=dm.pierce] positioned ~-0.6 ~-0.6 ~-0.6 run tag @a[team=blaze.team.b,dx=1.2,dy=1.2,dz=1.2,gamemode=adventure,limit=1,sort=nearest] add dm.victim
execute if entity @s if entity @s[tag=dm.team.b] unless entity @s[tag=dm.pierce] positioned ~-0.6 ~-0.6 ~-0.6 run tag @a[team=blaze.team.a,dx=1.2,dy=1.2,dz=1.2,gamemode=adventure,limit=1,sort=nearest] add dm.victim
execute if entity @s if entity @a[tag=dm.victim] if entity @s[tag=dm.fire] run function minecraft:blaze/dm/bullet/fire_burst
execute if entity @s if entity @a[tag=dm.victim] unless entity @s[tag=dm.fire] run function minecraft:blaze/dm/bullet/hit_player
execute if entity @s run tag @s remove dm.cur
execute if entity @s[tag=dm.hit] run function minecraft:blaze/dm/bullet/remove
