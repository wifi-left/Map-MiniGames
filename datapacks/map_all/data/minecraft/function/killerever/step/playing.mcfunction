##
## 密室杀手：游戏中倒计时
##
scoreboard players remove killer.time tick 1
execute if score killer.time tick matches 0 run return run function minecraft:killerever/over/timeout
execute store result bossbar killerever:timer value run scoreboard players get killer.time tick
function minecraft:killerever/timer/update_playing
