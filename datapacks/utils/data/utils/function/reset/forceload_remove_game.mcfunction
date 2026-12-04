# 公共重置 API：移除游戏区域的 forceload
data modify storage utils:reset fl.dim set from storage utils:reset current.game.dimension
execute store result storage utils:reset fl.x1 int 1 run data get storage utils:reset current.game.min[0]
execute store result storage utils:reset fl.z1 int 1 run data get storage utils:reset current.game.min[2]
execute store result storage utils:reset fl.x2 int 1 run data get storage utils:reset current.game.max[0]
execute store result storage utils:reset fl.z2 int 1 run data get storage utils:reset current.game.max[2]
function utils:reset/op_forceload_remove with storage utils:reset fl
