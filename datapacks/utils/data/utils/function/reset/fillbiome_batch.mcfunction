# 公共重置 API：把当前批次对应的粘贴区域填充为 current.fillbiome 指定的生物群系
# 调用方：step_copy（仅在 current.fillbiome 存在时）；区域与该批 clone 的目标区域完全相同
data modify storage utils:reset op.biome set from storage utils:reset current.fillbiome
execute store result storage utils:reset op.dest_x2 int 1 run scoreboard players get utils.reset.bdx2 state
execute store result storage utils:reset op.dest_y2 int 1 run scoreboard players get utils.reset.bdy2 state
execute store result storage utils:reset op.dest_z2 int 1 run scoreboard players get utils.reset.bdz2 state
function utils:reset/op_fillbiome with storage utils:reset op
