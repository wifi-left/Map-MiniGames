##
## 工坊大师：查找本队第一格未点亮的格子（结果写 workshop.bingo.found 与 found.i）
##
execute if score workshop.bingo.i board matches 25.. run return 0
execute store result storage workshop:tmp bidx.i int 1 run scoreboard players get workshop.bingo.i board
scoreboard players set workshop.bingo.cellstate board 0
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.bingo.gidx board run function workshop/bingo/read_cell with storage workshop:tmp bidx
execute if score workshop.bingo.cellstate board matches 0 run scoreboard players operation workshop.bingo.found.i board = workshop.bingo.i board
execute if score workshop.bingo.cellstate board matches 0 run return run scoreboard players set workshop.bingo.found board 1
scoreboard players add workshop.bingo.i board 1
return run function workshop/bingo/dbg_find_loop
