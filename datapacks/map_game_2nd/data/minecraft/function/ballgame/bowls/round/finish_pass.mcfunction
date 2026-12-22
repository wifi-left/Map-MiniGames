# 一遍击球完成，切换下一遍或结算本轮
scoreboard players set bowl.turn board 1
scoreboard players add bowl.pass board 1
execute if score bowl.round board matches 4 run return run function minecraft:ballgame/bowls/round/end_round
execute if score bowl.pass board matches ..2 run function minecraft:ballgame/bowls/round/start_turn
execute if score bowl.pass board matches 3 run function minecraft:ballgame/bowls/round/end_round
