# 公共重置 API：移除当前复制组条带的源/目标 forceload
data modify storage utils:reset fr.dim set from storage utils:reset current.copy.source_dimension
execute store result storage utils:reset fr.x1 int 1 run scoreboard players get utils.reset.copy_bx1 state
execute store result storage utils:reset fr.z1 int 1 run scoreboard players get utils.reset.sz0 state
execute store result storage utils:reset fr.x2 int 1 run scoreboard players get utils.reset.copy_bx2 state
execute store result storage utils:reset fr.z2 int 1 run scoreboard players get utils.reset.sz1 state
function utils:reset/forceload_remove

data modify storage utils:reset fr.dim set from storage utils:reset current.copy.dest_dimension
execute store result storage utils:reset fr.x1 int 1 run scoreboard players get utils.reset.copy_dx1 state
execute store result storage utils:reset fr.z1 int 1 run scoreboard players get utils.reset.cz0 state
execute store result storage utils:reset fr.x2 int 1 run scoreboard players get utils.reset.copy_dx2 state
execute store result storage utils:reset fr.z2 int 1 run scoreboard players get utils.reset.cz1 state
function utils:reset/forceload_remove
