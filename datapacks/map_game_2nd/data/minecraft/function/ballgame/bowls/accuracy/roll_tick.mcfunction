# 准度赛：滚动阶段每 tick
tag @e[type=sulfur_cube,tag=bowl.fallen] remove bowl.fallen
execute as @e[type=sulfur_cube,tag=bowl.target] run function minecraft:ballgame/bowls/lib/check_fall
execute as @e[type=sulfur_cube,tag=bowl.ball] run function minecraft:ballgame/bowls/lib/check_fall
execute as @e[type=sulfur_cube,tag=bowl.target,tag=bowl.fallen] run function minecraft:ballgame/bowls/target/snap
tag @e[type=sulfur_cube,tag=bowl.target,tag=bowl.fallen] remove bowl.fallen
execute as @e[type=sulfur_cube,tag=bowl.ball,tag=bowl.fallen] run return run function minecraft:ballgame/bowls/accuracy/out
execute as @e[type=sulfur_cube,tag=bowl.target] at @s if block ~ ~-1 ~ pink_wool run function minecraft:ballgame/bowls/target/snap
execute as @e[type=sulfur_cube,tag=bowl.target] at @s if block ~ ~-1 ~ black_wool run function minecraft:ballgame/bowls/target/snap
execute as @e[type=sulfur_cube,tag=bowl.target] at @s if block ~ ~-1 ~ red_wool run function minecraft:ballgame/bowls/target/snap
execute as @e[type=sulfur_cube,tag=bowl.ball] at @s if block ~ ~-1 ~ pink_wool run return run function minecraft:ballgame/bowls/accuracy/out
execute as @e[type=sulfur_cube,tag=bowl.ball] at @s if block ~ ~-1 ~ black_wool run return run function minecraft:ballgame/bowls/accuracy/out
execute as @e[type=sulfur_cube,tag=bowl.ball] at @s if block ~ ~-1 ~ red_wool run return run function minecraft:ballgame/bowls/accuracy/out
tag @e[type=sulfur_cube,tag=bowl.moving] remove bowl.moving
execute as @e[type=sulfur_cube,tag=bowl.ball] at @s run function minecraft:ballgame/bowls/lib/check_motion
execute as @e[type=sulfur_cube,tag=bowl.target] at @s run function minecraft:ballgame/bowls/lib/check_motion
execute if score bowl.timer board matches ..0 run return run function minecraft:ballgame/bowls/accuracy/resolve
execute unless entity @e[type=sulfur_cube,tag=bowl.moving] run function minecraft:ballgame/bowls/accuracy/resolve
