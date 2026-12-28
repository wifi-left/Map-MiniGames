# 公共重置 API：复制当前组的一层（源条带 → 目标条带）
data modify storage utils:reset op.src_dim set from storage utils:reset current.copy.source_dimension
data modify storage utils:reset op.dst_dim set from storage utils:reset current.copy.dest_dimension
execute store result storage utils:reset op.x1 int 1 run scoreboard players get utils.reset.copy_bx1 state
execute store result storage utils:reset op.z1 int 1 run scoreboard players get utils.reset.sz0 state
execute store result storage utils:reset op.x2 int 1 run scoreboard players get utils.reset.copy_bx2 state
execute store result storage utils:reset op.z2 int 1 run scoreboard players get utils.reset.sz1 state

# 当前源/目标 y 层
scoreboard players operation utils.reset.by1 state = utils.reset.sy0 state
scoreboard players operation utils.reset.by1 state += utils.reset.copy_layer state
scoreboard players operation utils.reset.bdy state = utils.reset.cy0 state
scoreboard players operation utils.reset.bdy state += utils.reset.copy_layer state
execute store result storage utils:reset op.y1 int 1 run scoreboard players get utils.reset.by1 state
execute store result storage utils:reset op.y2 int 1 run scoreboard players get utils.reset.by1 state

# 目标层坐标与范围（fillbiome 复用同批目标范围）
scoreboard players operation utils.reset.bdx state = utils.reset.copy_dx1 state
scoreboard players operation utils.reset.bdz state = utils.reset.cz0 state
scoreboard players operation utils.reset.bdx2 state = utils.reset.copy_dx2 state
scoreboard players operation utils.reset.bdy2 state = utils.reset.bdy state
scoreboard players operation utils.reset.bdz2 state = utils.reset.cz1 state
execute store result storage utils:reset op.dest_x int 1 run scoreboard players get utils.reset.bdx state
execute store result storage utils:reset op.dest_y int 1 run scoreboard players get utils.reset.bdy state
execute store result storage utils:reset op.dest_z int 1 run scoreboard players get utils.reset.bdz state

function utils:reset/op_clone with storage utils:reset op

scoreboard players add utils.reset.copy_layer state 1

# 可选：按 16 层（区块段 Y 边界）对目标条带执行一次 fillbiome，组末尾补最后一段
execute if data storage utils:reset current.fillbiome run function utils:reset/fillbiome_maybe
