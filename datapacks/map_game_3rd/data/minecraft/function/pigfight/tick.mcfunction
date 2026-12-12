execute in minecraft:overworld as @a[gamemode=adventure,team=pigfight] at @s run kill @e[type=item,distance=..5]
execute positioned 35 13 -202 as @a[distance=..2] run function minecraft:pigfight/died

kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{pigfight:true}}}}]

execute if score pigfight.state state matches 2..99 as @a[gamemode=adventure,team=pigfight] at @s run function minecraft:pigfight/back_vehicle
execute if score pigfight.state state matches 2..99 as @e[tag=pigfight.pig,type=!player] unless predicate action/is_player_ridden run kill @s