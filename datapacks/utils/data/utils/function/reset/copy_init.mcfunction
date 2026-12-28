# 公共重置 API：复制阶段初始化（按水平区块列分组，逐组加载条带并 clone 完整高度）
scoreboard players set utils.reset.copy_g state 0
scoreboard players set utils.reset.copy_layer state 0
scoreboard players set utils.reset.fb16 state 16

# 从清场阶段进入时撤掉游戏清场区 forceload
execute if score utils.reset.fl_stage state matches 1 run function utils:reset/forceload_remove_game

# 源区域高度 / z 长度
scoreboard players operation utils.reset.copy_dy state = utils.reset.sy1 state
scoreboard players operation utils.reset.copy_dy state -= utils.reset.sy0 state
scoreboard players add utils.reset.copy_dy state 1
scoreboard players operation utils.reset.copy_dz state = utils.reset.sz1 state
scoreboard players operation utils.reset.copy_dz state -= utils.reset.sz0 state
scoreboard players add utils.reset.copy_dz state 1

# 源区域 x 方向区块列范围（负坐标向下取整）
scoreboard players set utils.reset.cg16 state 16
scoreboard players operation utils.reset.cg_c1 state = utils.reset.sx0 state
scoreboard players operation utils.reset.cg_c1 state /= utils.reset.cg16 state
scoreboard players operation utils.reset.cg_tmp state = utils.reset.sx0 state
scoreboard players operation utils.reset.cg_tmp state %= utils.reset.cg16 state
execute if score utils.reset.sx0 state matches ..-1 if score utils.reset.cg_tmp state matches ..-1 run scoreboard players remove utils.reset.cg_c1 state 1
scoreboard players operation utils.reset.cg_c2 state = utils.reset.sx1 state
scoreboard players operation utils.reset.cg_c2 state /= utils.reset.cg16 state
scoreboard players operation utils.reset.cg_tmp state = utils.reset.sx1 state
scoreboard players operation utils.reset.cg_tmp state %= utils.reset.cg16 state
execute if score utils.reset.sx1 state matches ..-1 if score utils.reset.cg_tmp state matches ..-1 run scoreboard players remove utils.reset.cg_c2 state 1

# 每组区块列数 = cmax / (copy z 长度 * 16)，至少 1
scoreboard players operation utils.reset.cg_tmp state = utils.reset.copy_dz state
scoreboard players operation utils.reset.cg_tmp state *= utils.reset.cg16 state
scoreboard players operation utils.reset.cg_k state = utils.reset.cmax state
scoreboard players operation utils.reset.cg_k state /= utils.reset.cg_tmp state
execute if score utils.reset.cg_k state matches ..0 run scoreboard players set utils.reset.cg_k state 1

# 组数 = ceil(区块列数 / 每组列数)
scoreboard players operation utils.reset.cg_n state = utils.reset.cg_c2 state
scoreboard players operation utils.reset.cg_n state -= utils.reset.cg_c1 state
scoreboard players add utils.reset.cg_n state 1
scoreboard players operation utils.reset.cg_n state += utils.reset.cg_k state
scoreboard players remove utils.reset.cg_n state 1
scoreboard players operation utils.reset.cg_n state /= utils.reset.cg_k state

# 总批次数 = 组数 * 层数（每层一条 clone）
scoreboard players operation utils.reset.total state = utils.reset.cg_n state
scoreboard players operation utils.reset.total state *= utils.reset.copy_dy state

# 加载第 0 组
function utils:reset/copy_group_begin
