execute if score pigfight.settings.vehicle board matches 3 run return 1
scoreboard players set flag temp 0

execute if predicate action/is_sneak run damage @s 1 force_damage

execute on vehicle as @s[tag=pigfight.pig] run scoreboard players set flag temp 1
execute if score flag temp matches 1 run return 1
ride @s dismount

scoreboard players set flag temp 0
execute as @e[sort=nearest,tag=pigfight.pig,limit=1,distance=..15] unless predicate action/is_player_ridden run scoreboard players set flag temp 1
execute if score flag temp matches 0 run function minecraft:pigfight/summon_vehicle
# execute unless score flag temp matches 0 run damage @s 4 force_damage
ride @s mount @e[sort=nearest,tag=pigfight.pig,limit=1,distance=..15]