# 准度赛：本次击球结束，记录距离、清理并推进
execute as @e[type=sulfur_cube,tag=bowl.ball] run function minecraft:ballgame/bowls/accuracy/calc_dist
kill @e[tag=bowl.ball]
kill @e[type=text_display,tag=bowl.label]
function minecraft:ballgame/bowls/accuracy/next
