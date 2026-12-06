# 公共重置 API：内部宏，把 op 指定的目标区域填充为指定生物群系（整个区域都替换）
# 调用方：function utils:reset/op_fillbiome with storage utils:reset op
$execute in $(dst_dim) run fillbiome $(dest_x) $(dest_y) $(dest_z) $(dest_x2) $(dest_y2) $(dest_z2) $(biome)
