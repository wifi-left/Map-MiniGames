##
## 节奏回响：写入玩家档案（宏，参数 idx 来自 storage rhythm:temp entry）
##
$data modify storage rhythm:state players[$(idx)] set value {name:"",idx:$(idx),reached:1,finished:0b,time:0,rank:0}
