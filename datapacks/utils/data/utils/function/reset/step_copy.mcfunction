# 公共重置 API：复制一批（源区域 → 目标区域）
execute if score utils.reset.mode state matches 0 run function utils:reset/calc_layer
execute if score utils.reset.mode state matches 1 run function utils:reset/calc_strip

data modify storage utils:reset op.src_dim set from storage utils:reset current.copy.source_dimension
data modify storage utils:reset op.dst_dim set from storage utils:reset current.copy.dest_dimension
execute store result storage utils:reset op.x1 int 1 run scoreboard players get utils.reset.bx1 state
execute store result storage utils:reset op.y1 int 1 run scoreboard players get utils.reset.by1 state
execute store result storage utils:reset op.z1 int 1 run scoreboard players get utils.reset.bz1 state
execute store result storage utils:reset op.x2 int 1 run scoreboard players get utils.reset.bx2 state
execute store result storage utils:reset op.y2 int 1 run scoreboard players get utils.reset.by2 state
execute store result storage utils:reset op.z2 int 1 run scoreboard players get utils.reset.bz2 state

# 目标角 = dest.min + 这一批在源区域内的偏移
scoreboard players operation utils.reset.bdx state = utils.reset.bx1 state
scoreboard players operation utils.reset.bdx state -= utils.reset.x0 state
scoreboard players operation utils.reset.bdx state += utils.reset.dstx state
scoreboard players operation utils.reset.bdy state = utils.reset.by1 state
scoreboard players operation utils.reset.bdy state -= utils.reset.y0 state
scoreboard players operation utils.reset.bdy state += utils.reset.dsty state
scoreboard players operation utils.reset.bdz state = utils.reset.bz1 state
scoreboard players operation utils.reset.bdz state -= utils.reset.z0 state
scoreboard players operation utils.reset.bdz state += utils.reset.dstz state
execute store result storage utils:reset op.dest_x int 1 run scoreboard players get utils.reset.bdx state
execute store result storage utils:reset op.dest_y int 1 run scoreboard players get utils.reset.bdy state
execute store result storage utils:reset op.dest_z int 1 run scoreboard players get utils.reset.bdz state

# 这一批的目标区域另一角（尺寸与源批次相同），给可选的 fillbiome 用
scoreboard players operation utils.reset.bdx2 state = utils.reset.bx2 state
scoreboard players operation utils.reset.bdx2 state -= utils.reset.bx1 state
scoreboard players operation utils.reset.bdx2 state += utils.reset.bdx state
scoreboard players operation utils.reset.bdy2 state = utils.reset.by2 state
scoreboard players operation utils.reset.bdy2 state -= utils.reset.by1 state
scoreboard players operation utils.reset.bdy2 state += utils.reset.bdy state
scoreboard players operation utils.reset.bdz2 state = utils.reset.bz2 state
scoreboard players operation utils.reset.bdz2 state -= utils.reset.bz1 state
scoreboard players operation utils.reset.bdz2 state += utils.reset.bdz state

function utils:reset/op_clone with storage utils:reset op

# 可选：把这一批对应的粘贴区域填成 current.fillbiome 指定的生物群系
execute if data storage utils:reset current.fillbiome run function utils:reset/fillbiome_batch
