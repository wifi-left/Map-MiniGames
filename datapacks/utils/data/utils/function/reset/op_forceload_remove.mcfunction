# 公共重置 API：内部宏，移除一个区域的 forceload
# 调用方：function utils:reset/op_forceload_remove with storage utils:reset fl
$execute in $(dim) run forceload remove $(x1) $(z1) $(x2) $(z2)
