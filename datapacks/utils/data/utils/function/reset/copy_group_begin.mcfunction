# 公共重置 API：计算当前组（copy_g）条带边界，并加载该组源/目标条带
scoreboard players operation utils.reset.cg_s state = utils.reset.copy_g state
scoreboard players operation utils.reset.cg_s state *= utils.reset.cg_k state
scoreboard players operation utils.reset.cg_s state += utils.reset.cg_c1 state
scoreboard players operation utils.reset.cg_e state = utils.reset.cg_s state
scoreboard players operation utils.reset.cg_e state += utils.reset.cg_k state
scoreboard players remove utils.reset.cg_e state 1
execute if score utils.reset.cg_e state > utils.reset.cg_c2 state run scoreboard players operation utils.reset.cg_e state = utils.reset.cg_c2 state

# 源方块 x 范围（首/末组裁剪到源区域边界）
scoreboard players operation utils.reset.copy_bx1 state = utils.reset.cg_s state
scoreboard players operation utils.reset.copy_bx1 state *= utils.reset.cg16 state
execute if score utils.reset.copy_bx1 state < utils.reset.sx0 state run scoreboard players operation utils.reset.copy_bx1 state = utils.reset.sx0 state
scoreboard players operation utils.reset.copy_bx2 state = utils.reset.cg_e state
scoreboard players operation utils.reset.copy_bx2 state *= utils.reset.cg16 state
scoreboard players add utils.reset.copy_bx2 state 15
execute if score utils.reset.copy_bx2 state > utils.reset.sx1 state run scoreboard players operation utils.reset.copy_bx2 state = utils.reset.sx1 state

# 目标方块 x 范围 = 源 x + (dest_min.x - source_min.x)
scoreboard players operation utils.reset.copy_dx1 state = utils.reset.copy_bx1 state
scoreboard players operation utils.reset.copy_dx1 state -= utils.reset.sx0 state
scoreboard players operation utils.reset.copy_dx1 state += utils.reset.cx0 state
scoreboard players operation utils.reset.copy_dx2 state = utils.reset.copy_bx2 state
scoreboard players operation utils.reset.copy_dx2 state -= utils.reset.sx0 state
scoreboard players operation utils.reset.copy_dx2 state += utils.reset.cx0 state

# 本组源条带 forceload
data modify storage utils:reset fr.dim set from storage utils:reset current.copy.source_dimension
execute store result storage utils:reset fr.x1 int 1 run scoreboard players get utils.reset.copy_bx1 state
execute store result storage utils:reset fr.z1 int 1 run scoreboard players get utils.reset.sz0 state
execute store result storage utils:reset fr.x2 int 1 run scoreboard players get utils.reset.copy_bx2 state
execute store result storage utils:reset fr.z2 int 1 run scoreboard players get utils.reset.sz1 state
function utils:reset/forceload_add

# 本组目标条带 forceload
data modify storage utils:reset fr.dim set from storage utils:reset current.copy.dest_dimension
execute store result storage utils:reset fr.x1 int 1 run scoreboard players get utils.reset.copy_dx1 state
execute store result storage utils:reset fr.z1 int 1 run scoreboard players get utils.reset.cz0 state
execute store result storage utils:reset fr.x2 int 1 run scoreboard players get utils.reset.copy_dx2 state
execute store result storage utils:reset fr.z2 int 1 run scoreboard players get utils.reset.cz1 state
function utils:reset/forceload_add

scoreboard players set utils.reset.copy_layer state 0
scoreboard players set utils.reset.copy_fb_start state 0
scoreboard players set utils.reset.ready state 0
scoreboard players set utils.reset.fl_stage state 2
