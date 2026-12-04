# 公共重置 API：清场一批（把游戏区域内的这一批填成空气）
execute if score utils.reset.mode state matches 0 run function utils:reset/calc_layer
execute if score utils.reset.mode state matches 1 run function utils:reset/calc_strip

data modify storage utils:reset op.dim set from storage utils:reset current.game.dimension
execute store result storage utils:reset op.x1 int 1 run scoreboard players get utils.reset.bx1 state
execute store result storage utils:reset op.y1 int 1 run scoreboard players get utils.reset.by1 state
execute store result storage utils:reset op.z1 int 1 run scoreboard players get utils.reset.bz1 state
execute store result storage utils:reset op.x2 int 1 run scoreboard players get utils.reset.bx2 state
execute store result storage utils:reset op.y2 int 1 run scoreboard players get utils.reset.by2 state
execute store result storage utils:reset op.z2 int 1 run scoreboard players get utils.reset.bz2 state
function utils:reset/op_fill with storage utils:reset op
