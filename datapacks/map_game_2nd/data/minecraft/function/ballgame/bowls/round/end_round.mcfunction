# 一轮全部击球完成：本轮结束时判定目标球位置，再计分并决定下一阶段
scoreboard players set bowl.pass board 1
# 目标球停下后判定一次：不在金块则回到最近金块
execute as @e[type=sulfur_cube,tag=bowl.target] run function minecraft:ballgame/bowls/lib/stop_motion
execute as @e[type=sulfur_cube,tag=bowl.target] at @s run function minecraft:ballgame/bowls/target/settle
function minecraft:ballgame/bowls/round/score
execute if score bowl.round board matches 4 run return run function minecraft:ballgame/bowls/over/start
execute if score bowl.round board matches 1..2 run return run function minecraft:ballgame/bowls/round/set_next
execute if score bowl.round board matches 3 run function minecraft:ballgame/bowls/round/check_overtime
