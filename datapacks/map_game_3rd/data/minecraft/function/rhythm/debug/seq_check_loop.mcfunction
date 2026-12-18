##
## 节奏回响：调试——逐音校验 dbg_force.seq 的遍历循环
##
execute if score rhythm.dbg.i board >= rhythm.dbg.len board run return 0
execute store result storage rhythm:temp dbg_seq_idx.idx int 1 run scoreboard players get rhythm.dbg.i board
function minecraft:rhythm/debug/seq_check_i with storage rhythm:temp dbg_seq_idx
scoreboard players add rhythm.dbg.i board 1
return run function minecraft:rhythm/debug/seq_check_loop
