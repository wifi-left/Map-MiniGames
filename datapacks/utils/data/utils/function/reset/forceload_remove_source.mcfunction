# 公共重置 API：移除源区域的 forceload（自动分条；目标区域保留给游戏使用）
data modify storage utils:reset fr.dim set from storage utils:reset current.copy.source_dimension
execute store result storage utils:reset fr.x1 int 1 run data get storage utils:reset current.copy.source_min[0]
execute store result storage utils:reset fr.z1 int 1 run data get storage utils:reset current.copy.source_min[2]
execute store result storage utils:reset fr.x2 int 1 run data get storage utils:reset current.copy.source_max[0]
execute store result storage utils:reset fr.z2 int 1 run data get storage utils:reset current.copy.source_max[2]
function utils:reset/forceload_remove
