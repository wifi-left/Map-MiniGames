# 公共重置 API：复制阶段等待当前分组条带的源/目标角点加载完成
data modify storage utils:reset chk.dim set from storage utils:reset current.copy.source_dimension

# 源 min
execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.copy_bx1 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.sy0 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.sz0 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

# 源 max
execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.copy_bx2 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.sy1 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.sz1 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

# 目标 min
data modify storage utils:reset chk.dim set from storage utils:reset current.copy.dest_dimension
execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.copy_dx1 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.cy0 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.cz0 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

# 目标 max
execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.copy_dx2 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.cy1 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.cz1 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

scoreboard players set utils.reset.ready state 1
