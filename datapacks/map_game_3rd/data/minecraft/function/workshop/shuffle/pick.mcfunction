##
## 工坊大师：把 pool 中指定下标的订单追加到 orders 并移除（宏，参数 i）
##
$data modify storage workshop:data orders append from storage workshop:data pool[$(i)]
$data remove storage workshop:data pool[$(i)]
