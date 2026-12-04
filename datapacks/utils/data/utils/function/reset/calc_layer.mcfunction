# 公共重置 API：mode 0（一层/多层整层处理）
scoreboard players operation utils.reset.by1 state = utils.reset.done state
scoreboard players operation utils.reset.by1 state *= utils.reset.h state
scoreboard players operation utils.reset.by1 state += utils.reset.y0 state
scoreboard players operation utils.reset.by2 state = utils.reset.by1 state
scoreboard players operation utils.reset.by2 state += utils.reset.h state
scoreboard players remove utils.reset.by2 state 1
execute if score utils.reset.by2 state > utils.reset.y1 state run scoreboard players operation utils.reset.by2 state = utils.reset.y1 state

scoreboard players operation utils.reset.bx1 state = utils.reset.x0 state
scoreboard players operation utils.reset.bx2 state = utils.reset.x1 state
scoreboard players operation utils.reset.bz1 state = utils.reset.z0 state
scoreboard players operation utils.reset.bz2 state = utils.reset.z1 state
