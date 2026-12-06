scoreboard players remove killer.time tick 1
execute if score killer.time tick matches 0 run return run function minecraft:killerever/step/true_start
execute store result bossbar killerever:timer value run scoreboard players get killer.time tick
function minecraft:killerever/timer/update_countdown
# 只在最后 5 秒播放提示音
execute if score killer.time tick matches 1..5 as @a[team=play.killer] at @s run playsound ui.button.click player @s ~ ~ ~ 1 2 1
