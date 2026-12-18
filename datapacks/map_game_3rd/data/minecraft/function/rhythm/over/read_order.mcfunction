##
## 节奏回响：读取展示顺序表第 i 项为档案下标（宏，参数 i 来自 storage rhythm:temp order_get）
##
$execute store result storage rhythm:temp row_idx.idx int 1 run data get storage rhythm:temp order[$(i)]
