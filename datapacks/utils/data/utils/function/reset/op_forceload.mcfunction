# 公共重置 API：内部宏，给一个区域加 forceload
# 调用方：function utils:reset/op_forceload with storage utils:reset fl
$execute in $(dim) run forceload add $(x1) $(z1) $(x2) $(z2)
