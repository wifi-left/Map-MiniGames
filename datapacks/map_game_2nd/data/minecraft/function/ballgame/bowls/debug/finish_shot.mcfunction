# 调试：强制结束当前击球
execute if score bowl.phase board matches 2..3 run return run function minecraft:ballgame/bowls/debug/finish_accuracy_shot
execute if score bowl.phase board matches 4..5 run return run function minecraft:ballgame/bowls/debug/finish_round_shot
