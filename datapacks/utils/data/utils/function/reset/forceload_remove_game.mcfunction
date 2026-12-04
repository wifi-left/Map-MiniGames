# 公共重置 API：移除 current.game 的 forceload（自动分条，与 forceload_game 对称）
execute unless data storage utils:reset current.game.min[0] run return 0
data modify storage utils:reset fr.dim set from storage utils:reset current.game.dimension
execute store result storage utils:reset fr.x1 int 1 run data get storage utils:reset current.game.min[0]
execute store result storage utils:reset fr.z1 int 1 run data get storage utils:reset current.game.min[2]
execute store result storage utils:reset fr.x2 int 1 run data get storage utils:reset current.game.max[0]
execute store result storage utils:reset fr.z2 int 1 run data get storage utils:reset current.game.max[2]
function utils:reset/forceload_remove
