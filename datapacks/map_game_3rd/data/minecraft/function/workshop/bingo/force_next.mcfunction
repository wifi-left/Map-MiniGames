##
## 工坊大师：调试——为执行者所在队伍点亮下一格未点亮的格子（Bingo 模式下 force_complete 调用）
##
scoreboard players operation workshop.bingo.gidx board = @s workshop.idx
scoreboard players set workshop.bingo.i board 0
scoreboard players set workshop.bingo.found board 0
function workshop/bingo/dbg_find_loop
execute if score workshop.bingo.found board matches 0 run return run tellraw @s ["§e[工坊大师调试] 本队 25 格已全部点亮。"]

execute store result storage workshop:tmp bidx.i int 1 run scoreboard players get workshop.bingo.found.i board
function workshop/bingo/load_cell with storage workshop:tmp bidx
data modify storage workshop:tmp bfound set from storage workshop:tmp bcell
function workshop/bingo/apply_mark
