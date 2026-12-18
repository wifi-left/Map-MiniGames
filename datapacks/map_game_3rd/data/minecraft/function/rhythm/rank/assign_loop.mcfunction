##
## 节奏回响：为与最佳成绩相同的档案写入名次的遍历循环
##
execute if score rhythm.rank.i board >= rhythm.rank.n board run return 0
execute store result storage rhythm:temp rank_i.idx int 1 run scoreboard players get rhythm.rank.i board
function minecraft:rhythm/rank/assign_i with storage rhythm:temp rank_i
scoreboard players add rhythm.rank.i board 1
return run function minecraft:rhythm/rank/assign_loop
