##
## 节奏回响：按执行者玩家当前 progress 刷新待输入音符 expect（执行者为玩家）
##
data modify storage rhythm:temp seq_read set value {idx:0}
execute store result storage rhythm:temp seq_read.idx int 1 run scoreboard players get @s rhythm.progress
function minecraft:rhythm/seq/read_expect with storage rhythm:temp seq_read
