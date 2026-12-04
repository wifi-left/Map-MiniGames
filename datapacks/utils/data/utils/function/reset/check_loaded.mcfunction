# 公共重置 API：等待源区域和目标区域加载完成
# forceload 已经覆盖整个矩形，这里只检查 from / target 的 min、max 两个角落
data modify storage utils:reset chk.dim set from storage utils:reset current.copy.source_dimension

# 源 min
execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.sx0 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.sy0 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.sz0 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

# 源 max
execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.sx1 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.sy1 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.sz1 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

# 目标 min
data modify storage utils:reset chk.dim set from storage utils:reset current.copy.dest_dimension
execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.cx0 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.cy0 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.cz0 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

# 目标 max
execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.cx1 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.cy1 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.cz1 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

# 游戏区域（清场范围）可能比粘贴区更大，有 current.game 时再等它加载完
execute if data storage utils:reset current.game run function utils:reset/check_loaded_game
execute unless data storage utils:reset current.game run scoreboard players set utils.reset.ready state 1
