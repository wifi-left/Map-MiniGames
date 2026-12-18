##
## 节奏回响：按档案下标加载档案到展示行（宏，参数 idx 来自 storage rhythm:temp row_idx/self_idx）
##
data modify storage rhythm:temp row set value {}
$execute if data storage rhythm:state players[$(idx)] run data modify storage rhythm:temp row set from storage rhythm:state players[$(idx)]
