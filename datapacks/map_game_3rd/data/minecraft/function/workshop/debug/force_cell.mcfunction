##
## 工坊大师：调试——为执行者所在队伍点亮指定格（1..25）
## 用法（以当前上场玩家身份执行）：/function workshop/debug/force_cell {index:13}
##
$scoreboard players set workshop.bingo.found.i board $(index)
execute unless score workshop.bingo.found.i board matches 1..25 run return run tellraw @s ["§c[工坊大师调试] index 必须为 1..25 的整数。"]
execute unless score workshop.state state matches 3 run return run tellraw @s ["§c[工坊大师调试] 仅波次进行中（state=3）可点亮格子。"]
execute unless entity @s[team=workshop,scores={workshop.slot=0..15}] run return run tellraw @s ["§c[工坊大师调试] 只有当前波次上场玩家可以执行。"]

scoreboard players remove workshop.bingo.found.i board 1
scoreboard players operation workshop.bingo.gidx board = @s workshop.idx
execute store result storage workshop:tmp bidx.i int 1 run scoreboard players get workshop.bingo.found.i board
function workshop/bingo/load_cell with storage workshop:tmp bidx
data modify storage workshop:tmp bfound set from storage workshop:tmp bcell
function workshop/bingo/apply_mark
