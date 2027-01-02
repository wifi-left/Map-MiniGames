# 本次击球结束，推进到下一位玩家或下一遍
tag @a[team=ballgame] remove bowl.current
scoreboard players add bowl.turn board 1
execute if score bowl.turn board <= bowl.total board run function minecraft:ballgame/bowls/round/start_turn
execute if score bowl.turn board > bowl.total board run function minecraft:ballgame/bowls/round/finish_pass
