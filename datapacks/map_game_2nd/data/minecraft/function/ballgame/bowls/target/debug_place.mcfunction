# 调试：把目标球放到 bowl.debug.point 指定的固定点
execute unless entity @e[type=sulfur_cube,tag=bowl.target] run function minecraft:ballgame/bowls/target/summon
execute as @e[type=sulfur_cube,tag=bowl.target] run tp @s 680 -58 -181
execute if score bowl.debug.point board matches 2 as @e[type=sulfur_cube,tag=bowl.target] run tp @s 686 -58 -181
execute if score bowl.debug.point board matches 3 as @e[type=sulfur_cube,tag=bowl.target] run tp @s 686 -58 -173
execute if score bowl.debug.point board matches 4 as @e[type=sulfur_cube,tag=bowl.target] run tp @s 680 -58 -173
execute if score bowl.debug.point board matches 5 as @e[type=sulfur_cube,tag=bowl.target] run tp @s 680 -58 -164
execute if score bowl.debug.point board matches 6 as @e[type=sulfur_cube,tag=bowl.target] run tp @s 686 -58 -164
execute as @e[type=sulfur_cube,tag=bowl.target] run function minecraft:ballgame/bowls/lib/stop_motion
tag @e[type=sulfur_cube,tag=bowl.target] remove bowl.moving
