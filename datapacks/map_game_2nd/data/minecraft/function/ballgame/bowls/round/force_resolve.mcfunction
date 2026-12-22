# 滚动超时：视为所有球已停稳
execute as @e[type=sulfur_cube,tag=bowl.ball] run function minecraft:ballgame/bowls/lib/stop_motion
execute as @e[type=sulfur_cube,tag=bowl.target] run function minecraft:ballgame/bowls/lib/stop_motion
function minecraft:ballgame/bowls/round/finish_shot
