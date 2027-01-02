execute as @a[x=-55,y=-62,z=572,distance=..2,team=pillar,gamemode=!spectator,gamemode=!creative] at @s run function pillar/died
execute as @a[team=pillar,gamemode=!spectator,gamemode=!creative] at @s run kill @s[y=-67,dy=-250]
execute if score pillar.state state matches 3 as @a[team=pillar,gamemode=!spectator,gamemode=!creative] at @s run kill @s[y=41,dy=2]
execute in airworld as @e[type=!player] at @s run kill @s[y=-65,dy=-20]

execute if score pillar.state state matches 3 run function minecraft:pillar/phase/tick
