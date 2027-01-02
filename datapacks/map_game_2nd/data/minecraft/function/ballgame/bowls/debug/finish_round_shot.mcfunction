execute as @e[type=sulfur_cube,tag=bowl.ball,tag=bowl.ball.await] run tag @s remove bowl.ball.await
execute if score bowl.phase board matches 4 run scoreboard players set bowl.phase board 5
execute as @a[team=ballgame,tag=bowl.current] run function minecraft:ballgame/bowls/player/leave_turn
function minecraft:ballgame/bowls/round/force_resolve
