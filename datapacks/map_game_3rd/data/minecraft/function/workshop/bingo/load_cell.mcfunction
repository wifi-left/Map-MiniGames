##
## 工坊大师：按 0 起始下标读取 Bingo 格子订单（宏参数 i）
## 输出 storage workshop:tmp bcell
##
$data modify storage workshop:tmp bcell set from storage workshop:data orders[$(i)]
