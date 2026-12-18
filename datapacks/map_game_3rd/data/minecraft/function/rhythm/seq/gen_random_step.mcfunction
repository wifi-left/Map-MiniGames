##
## 节奏回响：纯随机生成 1 个音符（1..8 均匀随机，允许重复）
##
execute store result storage rhythm:temp seq_item int 1 run random value 1..8
data modify storage rhythm:state seq append from storage rhythm:temp seq_item
