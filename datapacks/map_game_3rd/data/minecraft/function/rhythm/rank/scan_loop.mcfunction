##
## 节奏回响：扫描全部档案寻找最佳未排名者的遍历循环
##
execute if score rhythm.rank.i board >= rhythm.rank.n board run return 0
execute store result storage rhythm:temp rank_i.idx int 1 run scoreboard players get rhythm.rank.i board
function minecraft:rhythm/rank/scan_i with storage rhythm:temp rank_i
scoreboard players add rhythm.rank.i board 1
return run function minecraft:rhythm/rank/scan_loop
