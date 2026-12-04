# 公共重置 API：内部宏，把源区域复制到目标区域
# 调用方：function utils:reset/op_clone with storage utils:reset op
$execute in $(dst_dim) run clone from $(src_dim) $(x1) $(y1) $(z1) $(x2) $(y2) $(z2) $(dest_x) $(dest_y) $(dest_z) strict
