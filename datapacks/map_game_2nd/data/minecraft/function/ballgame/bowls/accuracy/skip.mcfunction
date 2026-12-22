# 当前次序没有在线玩家时跳过
scoreboard players add bowl.turn board 1
execute if score bowl.turn board <= bowl.total board run function minecraft:ballgame/bowls/accuracy/start_turn
execute if score bowl.turn board > bowl.total board run function minecraft:ballgame/bowls/accuracy/finish
