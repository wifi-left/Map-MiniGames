##
## 工坊大师：Bingo 扫描当前 tier 下标 workshop.bingo.i（0..24）的格子（玩家执行）
##
execute if score workshop.bingo.found board matches 1 run return 0
execute if score workshop.bingo.i board matches 25.. run return 0

execute store result storage workshop:tmp bidx.i int 1 run scoreboard players get workshop.bingo.i board
function workshop/bingo/load_cell with storage workshop:tmp bidx

execute store result score workshop.bingo.ctier board run data get storage workshop:tmp bcell.tier
execute unless score workshop.bingo.ctier board = workshop.bingo.tier board run return run function workshop/bingo/next_cell

# 读取本队此格完成状态
scoreboard players set workshop.bingo.cellstate board 0
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.bingo.gidx board run function workshop/bingo/read_cell with storage workshop:tmp bidx

# 谓词检测（无论是否已完成都测，用于区分“重复交付已完成格”）
scoreboard players set workshop.bingo.predhit board 0
function workshop/bingo/pred_check with storage workshop:tmp bcell
execute if score workshop.bingo.cellstate board matches 1 if score workshop.bingo.predhit board matches 1 run scoreboard players set workshop.bingo.matched_done board 1

# 未完成且匹配 → 记录并终止扫描
execute if score workshop.bingo.cellstate board matches 0 if score workshop.bingo.predhit board matches 1 run scoreboard players set workshop.bingo.found board 1
execute if score workshop.bingo.found board matches 1 run data modify storage workshop:tmp bfound set from storage workshop:tmp bcell
execute if score workshop.bingo.found board matches 1 run scoreboard players operation workshop.bingo.found.i board = workshop.bingo.i board
execute if score workshop.bingo.found board matches 1 run return 0

return run function workshop/bingo/next_cell
