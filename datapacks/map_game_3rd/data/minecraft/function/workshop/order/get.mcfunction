##
## 工坊大师：按索引读取当前订单与下一单名称（宏）
## 参数：i（当前订单 0 起始下标）、j（下一单下标）
## 输出：storage workshop:tmp cur（name/guide/pred/icon/next）
##
$data modify storage workshop:tmp cur set from storage workshop:data orders[$(i)]
data modify storage workshop:tmp cur.next set value "已无更多订单"
$data modify storage workshop:tmp cur.next set from storage workshop:data orders[$(j)].name
