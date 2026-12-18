##
## 节奏回响：调试——校验 dbg_force.seq 第 idx 音为严格整数且位于 1..8（宏，参数来自 storage rhythm:temp dbg_seq_idx）
## 每轮先重置临时分与临时元素，避免沿用上一音或旧调用的值
##
scoreboard players set rhythm.dbg.note board 0
data remove storage rhythm:temp dbg_elem
$execute unless data storage rhythm:temp dbg_force.seq[$(idx)] run scoreboard players set rhythm.dbg.bad board 1
$execute if data storage rhythm:temp dbg_force.seq[$(idx)] run data modify storage rhythm:temp dbg_elem.value set from storage rhythm:temp dbg_force.seq[$(idx)]
execute if data storage rhythm:temp dbg_elem.value store result score rhythm.dbg.note board run data get storage rhythm:temp dbg_elem.value
execute store result storage rhythm:temp dbg_norm.note int 1 run scoreboard players get rhythm.dbg.note board
function minecraft:rhythm/debug/verify_note with storage rhythm:temp dbg_norm
execute if score rhythm.dbg.note board matches ..0 run scoreboard players set rhythm.dbg.bad board 1
execute if score rhythm.dbg.note board matches 9.. run scoreboard players set rhythm.dbg.bad board 1
