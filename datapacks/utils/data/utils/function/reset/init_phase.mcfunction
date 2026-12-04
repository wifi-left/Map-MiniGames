# 公共重置 API：读取当前阶段的区域并计算分批
scoreboard players set utils.reset.done state 0
scoreboard players set utils.reset.total state 0

# 阶段 6：复制源区域 → 粘贴盒
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.max state = utils.reset.cmax state
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.x0 state = utils.reset.sx0 state
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.y0 state = utils.reset.sy0 state
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.z0 state = utils.reset.sz0 state
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.x1 state = utils.reset.sx1 state
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.y1 state = utils.reset.sy1 state
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.z1 state = utils.reset.sz1 state
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.dstx state = utils.reset.cx0 state
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.dsty state = utils.reset.cy0 state
execute if score utils.reset.phase state matches 6 run scoreboard players operation utils.reset.dstz state = utils.reset.cz0 state

# 阶段 0..5：游戏区域挖掉粘贴盒
execute if score utils.reset.phase state matches 0..5 run scoreboard players operation utils.reset.max state = utils.reset.fmax state
execute if score utils.reset.phase state matches 0..5 run scoreboard players operation utils.reset.x0 state = utils.reset.gx0 state
execute if score utils.reset.phase state matches 0..5 run scoreboard players operation utils.reset.y0 state = utils.reset.gy0 state
execute if score utils.reset.phase state matches 0..5 run scoreboard players operation utils.reset.z0 state = utils.reset.gz0 state
execute if score utils.reset.phase state matches 0..5 run scoreboard players operation utils.reset.x1 state = utils.reset.gx1 state
execute if score utils.reset.phase state matches 0..5 run scoreboard players operation utils.reset.y1 state = utils.reset.gy1 state
execute if score utils.reset.phase state matches 0..5 run scoreboard players operation utils.reset.z1 state = utils.reset.gz1 state

# 阶段 0：下方 y < 粘贴盒
execute if score utils.reset.phase state matches 0 run scoreboard players operation utils.reset.y1 state = utils.reset.cy0 state
execute if score utils.reset.phase state matches 0 run scoreboard players remove utils.reset.y1 state 1

# 阶段 1：上方 y > 粘贴盒
execute if score utils.reset.phase state matches 1 run scoreboard players operation utils.reset.y0 state = utils.reset.cy1 state
execute if score utils.reset.phase state matches 1 run scoreboard players operation utils.reset.y0 state += utils.reset.one state

# 阶段 2：西侧 x < 粘贴盒（只取粘贴盒的 y 范围）
execute if score utils.reset.phase state matches 2 run scoreboard players operation utils.reset.x1 state = utils.reset.cx0 state
execute if score utils.reset.phase state matches 2 run scoreboard players remove utils.reset.x1 state 1
execute if score utils.reset.phase state matches 2 run scoreboard players operation utils.reset.y0 state = utils.reset.cy0 state
execute if score utils.reset.phase state matches 2 run scoreboard players operation utils.reset.y1 state = utils.reset.cy1 state

# 阶段 3：东侧 x > 粘贴盒（只取粘贴盒的 y 范围）
execute if score utils.reset.phase state matches 3 run scoreboard players operation utils.reset.x0 state = utils.reset.cx1 state
execute if score utils.reset.phase state matches 3 run scoreboard players operation utils.reset.x0 state += utils.reset.one state
execute if score utils.reset.phase state matches 3 run scoreboard players operation utils.reset.y0 state = utils.reset.cy0 state
execute if score utils.reset.phase state matches 3 run scoreboard players operation utils.reset.y1 state = utils.reset.cy1 state

# 阶段 4：北侧 z < 粘贴盒（只取粘贴盒的 x/y 范围）
execute if score utils.reset.phase state matches 4 run scoreboard players operation utils.reset.z1 state = utils.reset.cz0 state
execute if score utils.reset.phase state matches 4 run scoreboard players remove utils.reset.z1 state 1
execute if score utils.reset.phase state matches 4 run scoreboard players operation utils.reset.x0 state = utils.reset.cx0 state
execute if score utils.reset.phase state matches 4 run scoreboard players operation utils.reset.x1 state = utils.reset.cx1 state
execute if score utils.reset.phase state matches 4 run scoreboard players operation utils.reset.y0 state = utils.reset.cy0 state
execute if score utils.reset.phase state matches 4 run scoreboard players operation utils.reset.y1 state = utils.reset.cy1 state

# 阶段 5：南侧 z > 粘贴盒（只取粘贴盒的 x/y 范围）
execute if score utils.reset.phase state matches 5 run scoreboard players operation utils.reset.z0 state = utils.reset.cz1 state
execute if score utils.reset.phase state matches 5 run scoreboard players operation utils.reset.z0 state += utils.reset.one state
execute if score utils.reset.phase state matches 5 run scoreboard players operation utils.reset.x0 state = utils.reset.cx0 state
execute if score utils.reset.phase state matches 5 run scoreboard players operation utils.reset.x1 state = utils.reset.cx1 state
execute if score utils.reset.phase state matches 5 run scoreboard players operation utils.reset.y0 state = utils.reset.cy0 state
execute if score utils.reset.phase state matches 5 run scoreboard players operation utils.reset.y1 state = utils.reset.cy1 state

# 尺寸
scoreboard players operation utils.reset.dx state = utils.reset.x1 state
scoreboard players operation utils.reset.dx state -= utils.reset.x0 state
scoreboard players add utils.reset.dx state 1
scoreboard players operation utils.reset.dy state = utils.reset.y1 state
scoreboard players operation utils.reset.dy state -= utils.reset.y0 state
scoreboard players add utils.reset.dy state 1
scoreboard players operation utils.reset.dz state = utils.reset.z1 state
scoreboard players operation utils.reset.dz state -= utils.reset.z0 state
scoreboard players add utils.reset.dz state 1

# 空盒子（任一维 <= 0）直接把 total 留成 0，由 tick 跳到下一阶段
execute if score utils.reset.dx state matches 1.. if score utils.reset.dy state matches 1.. if score utils.reset.dz state matches 1.. run function utils:reset/calc_batches
