# 公共重置 API：根据 dx/dy/dz/max 计算分批
scoreboard players operation utils.reset.lb state = utils.reset.dx state
scoreboard players operation utils.reset.lb state *= utils.reset.dz state
scoreboard players set utils.reset.mode state 1
execute if score utils.reset.lb state <= utils.reset.max state run scoreboard players set utils.reset.mode state 0

# 条带模式
scoreboard players operation utils.reset.w state = utils.reset.max state
scoreboard players operation utils.reset.w state /= utils.reset.dz state
execute if score utils.reset.w state matches ..0 run scoreboard players set utils.reset.w state 1
scoreboard players operation utils.reset.spl state = utils.reset.dx state
scoreboard players operation utils.reset.spl state += utils.reset.w state
scoreboard players remove utils.reset.spl state 1
scoreboard players operation utils.reset.spl state /= utils.reset.w state

# 多层模式
scoreboard players operation utils.reset.h state = utils.reset.max state
scoreboard players operation utils.reset.h state /= utils.reset.lb state
execute if score utils.reset.h state matches ..0 run scoreboard players set utils.reset.h state 1

# 总批次数
execute if score utils.reset.mode state matches 0 run scoreboard players operation utils.reset.total state = utils.reset.dy state
execute if score utils.reset.mode state matches 0 run scoreboard players operation utils.reset.total state += utils.reset.h state
execute if score utils.reset.mode state matches 0 run scoreboard players remove utils.reset.total state 1
execute if score utils.reset.mode state matches 0 run scoreboard players operation utils.reset.total state /= utils.reset.h state
execute if score utils.reset.mode state matches 1 run scoreboard players operation utils.reset.total state = utils.reset.dy state
execute if score utils.reset.mode state matches 1 run scoreboard players operation utils.reset.total state *= utils.reset.spl state
