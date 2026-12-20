##
## 蓝图筑造：按 0 起始下标从样板清单取出一条记录到 storage blueprint:tmp cur（宏）
## 参数：i（0 .. 样板数量-1）
##
$data modify storage blueprint:tmp cur set from storage blueprint:data samples[$(i)]
