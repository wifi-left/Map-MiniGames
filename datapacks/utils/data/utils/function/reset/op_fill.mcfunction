# 公共重置 API：内部宏，把 op 参数指定的区域填成空气
# 调用方：function utils:reset/op_fill with storage utils:reset op
$execute in $(dim) run fill $(x1) $(y1) $(z1) $(x2) $(y2) $(z2) air strict
