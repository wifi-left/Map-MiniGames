# 公共重置 API：把当前组已复制的一段 Y 层（copy_fb_start .. copy_layer-1）目标条带填成生物群系
scoreboard players operation utils.reset.bdx state = utils.reset.copy_dx1 state
scoreboard players operation utils.reset.bdy state = utils.reset.cy0 state
scoreboard players operation utils.reset.bdy state += utils.reset.copy_fb_start state
scoreboard players operation utils.reset.bdz state = utils.reset.cz0 state
scoreboard players operation utils.reset.bdx2 state = utils.reset.copy_dx2 state
scoreboard players operation utils.reset.bdy2 state = utils.reset.cy0 state
scoreboard players operation utils.reset.bdy2 state += utils.reset.copy_layer state
scoreboard players remove utils.reset.bdy2 state 1
scoreboard players operation utils.reset.bdz2 state = utils.reset.cz1 state

data modify storage utils:reset op.dst_dim set from storage utils:reset current.copy.dest_dimension
data modify storage utils:reset op.biome set from storage utils:reset current.fillbiome
execute store result storage utils:reset op.dest_x int 1 run scoreboard players get utils.reset.bdx state
execute store result storage utils:reset op.dest_y int 1 run scoreboard players get utils.reset.bdy state
execute store result storage utils:reset op.dest_z int 1 run scoreboard players get utils.reset.bdz state
execute store result storage utils:reset op.dest_x2 int 1 run scoreboard players get utils.reset.bdx2 state
execute store result storage utils:reset op.dest_y2 int 1 run scoreboard players get utils.reset.bdy2 state
execute store result storage utils:reset op.dest_z2 int 1 run scoreboard players get utils.reset.bdz2 state
function utils:reset/op_fillbiome with storage utils:reset op

scoreboard players operation utils.reset.copy_fb_start state = utils.reset.copy_layer state
