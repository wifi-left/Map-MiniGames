# 准度赛：推进到下一名玩家
tag @a[team=ballgame] remove bowl.current
scoreboard players add bowl.turn board 1
execute if score bowl.turn board <= bowl.total board run function minecraft:ballgame/bowls/accuracy/start_turn
execute if score bowl.turn board > bowl.total board run function minecraft:ballgame/bowls/accuracy/finish
