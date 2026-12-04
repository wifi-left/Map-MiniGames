# 公共重置 API：mode 1（一层拆成多条 X 条带）
scoreboard players operation utils.reset.layer state = utils.reset.done state
scoreboard players operation utils.reset.layer state /= utils.reset.spl state
scoreboard players operation utils.reset.strip state = utils.reset.done state
scoreboard players operation utils.reset.strip state %= utils.reset.spl state

scoreboard players operation utils.reset.bx1 state = utils.reset.strip state
scoreboard players operation utils.reset.bx1 state *= utils.reset.w state
scoreboard players operation utils.reset.bx1 state += utils.reset.x0 state
scoreboard players operation utils.reset.bx2 state = utils.reset.bx1 state
scoreboard players operation utils.reset.bx2 state += utils.reset.w state
scoreboard players remove utils.reset.bx2 state 1
execute if score utils.reset.bx2 state > utils.reset.x1 state run scoreboard players operation utils.reset.bx2 state = utils.reset.x1 state

scoreboard players operation utils.reset.by1 state = utils.reset.layer state
scoreboard players operation utils.reset.by1 state += utils.reset.y0 state
scoreboard players operation utils.reset.by2 state = utils.reset.by1 state

scoreboard players operation utils.reset.bz1 state = utils.reset.z0 state
scoreboard players operation utils.reset.bz2 state = utils.reset.z1 state
