##
## 工坊大师：从 tpool 抽取指定下标订单追加到 pool 并移除（宏，参数 i）
##
$data modify storage workshop:data pool append from storage workshop:data tpool[$(i)]
$data remove storage workshop:data tpool[$(i)]
