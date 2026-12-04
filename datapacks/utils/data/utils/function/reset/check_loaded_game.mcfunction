# 公共重置 API：等待游戏区域（清场范围）加载完成（min/max 两个角落）
data modify storage utils:reset chk.dim set from storage utils:reset current.game.dimension

execute store result storage utils:reset chk.x int 1 run data get storage utils:reset current.game.min[0]
execute store result storage utils:reset chk.y int 1 run data get storage utils:reset current.game.min[1]
execute store result storage utils:reset chk.z int 1 run data get storage utils:reset current.game.min[2]
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

execute store result storage utils:reset chk.x int 1 run data get storage utils:reset current.game.max[0]
execute store result storage utils:reset chk.y int 1 run data get storage utils:reset current.game.max[1]
execute store result storage utils:reset chk.z int 1 run data get storage utils:reset current.game.max[2]
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

scoreboard players set utils.reset.ready state 1
