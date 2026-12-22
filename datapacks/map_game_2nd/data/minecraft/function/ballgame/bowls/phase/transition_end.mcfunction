# 阶段 6 过渡倒计时结束
execute if score bowl.pending board matches 1 run return run function minecraft:ballgame/bowls/round/begin_next
execute if score bowl.pending board matches 2 run return run function minecraft:ballgame/bowls/round/begin_overtime
execute unless score bowl.pending board matches 1..2 run scoreboard players set bowl.phase board 0
