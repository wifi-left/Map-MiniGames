# 游玩区域永久 forceload：复用 utils 的自动分条 API（区域 = utils:reset game）
# 这样清场区域改了以后，这里的 forceload 会跟着变，不需要再手写分条
execute unless data storage utils:reset game.min[0] run return 0
data modify storage utils:reset fr.dim set from storage utils:reset game.dimension
execute store result storage utils:reset fr.x1 int 1 run data get storage utils:reset game.min[0]
execute store result storage utils:reset fr.z1 int 1 run data get storage utils:reset game.min[2]
execute store result storage utils:reset fr.x2 int 1 run data get storage utils:reset game.max[0]
execute store result storage utils:reset fr.z2 int 1 run data get storage utils:reset game.max[2]
function utils:reset/forceload_add
