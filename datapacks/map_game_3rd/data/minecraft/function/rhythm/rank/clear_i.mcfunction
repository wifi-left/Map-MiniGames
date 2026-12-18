##
## 节奏回响：清空第 idx 个档案的名次（宏，参数 idx 来自 storage rhythm:temp rank_i）
##
$execute if data storage rhythm:state players[$(idx)] run data modify storage rhythm:state players[$(idx)].rank set value 0
