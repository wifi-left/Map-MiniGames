# 准度赛瞄准超时：移除该球并跳过
execute as @a[team=ballgame,tag=bowl.current] run function minecraft:ballgame/bowls/player/leave_turn
execute in overworld run kill @e[tag=bowl.ball.await]
tellraw @a[team=ballgame] ["\u00a7c准度赛击球超时，跳过该球。"]
function minecraft:ballgame/bowls/accuracy/next
