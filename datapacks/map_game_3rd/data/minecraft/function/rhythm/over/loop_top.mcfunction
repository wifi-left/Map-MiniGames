##
## 节奏回响：按展示顺序输出前 5 名（循环；order 已按名次升序，遇到名次 >5 即结束）
##
execute if score rhythm.disp.i board >= rhythm.disp.n board run return 0
execute store result storage rhythm:temp order_get.i int 1 run scoreboard players get rhythm.disp.i board
function minecraft:rhythm/over/read_order with storage rhythm:temp order_get
function minecraft:rhythm/over/load_row with storage rhythm:temp row_idx
execute store result score rhythm.disp.r board run data get storage rhythm:temp row.rank
execute if score rhythm.disp.r board matches 6.. run return 0
function minecraft:rhythm/over/show_row
scoreboard players add rhythm.disp.i board 1
return run function minecraft:rhythm/over/loop_top
