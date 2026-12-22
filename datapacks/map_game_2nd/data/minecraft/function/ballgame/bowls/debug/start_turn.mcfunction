# 调试：按当前阶段开始当前顺序玩家的击球
execute if score bowl.phase board matches 2 run return run function minecraft:ballgame/bowls/accuracy/start_turn
execute if score bowl.phase board matches 4 run return run function minecraft:ballgame/bowls/round/start_turn
