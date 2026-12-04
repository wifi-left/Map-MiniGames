# 公共重置 API：移除本次任务添加的所有 forceload
# 游玩区域的 forceload 由调用方在 on_finish 里重新添加，不在这里保留

# 源区域
function utils:reset/forceload_remove_source

# 目标粘贴区域 = dest_min + 源区域 x/z 尺寸
execute store result score utils.reset.fx state run data get storage utils:reset current.copy.source_min[0]
execute store result score utils.reset.ex state run data get storage utils:reset current.copy.source_max[0]
execute store result score utils.reset.fz state run data get storage utils:reset current.copy.source_min[2]
execute store result score utils.reset.ez state run data get storage utils:reset current.copy.source_max[2]
scoreboard players operation utils.reset.ex state -= utils.reset.fx state
scoreboard players operation utils.reset.ez state -= utils.reset.fz state
execute store result score utils.reset.fx state run data get storage utils:reset current.copy.dest_min[0]
execute store result score utils.reset.fz state run data get storage utils:reset current.copy.dest_min[2]
scoreboard players operation utils.reset.ex state += utils.reset.fx state
scoreboard players operation utils.reset.ez state += utils.reset.fz state
data modify storage utils:reset fl.dim set from storage utils:reset current.copy.dest_dimension
execute store result storage utils:reset fl.x1 int 1 run scoreboard players get utils.reset.fx state
execute store result storage utils:reset fl.z1 int 1 run scoreboard players get utils.reset.fz state
execute store result storage utils:reset fl.x2 int 1 run scoreboard players get utils.reset.ex state
execute store result storage utils:reset fl.z2 int 1 run scoreboard players get utils.reset.ez state
function utils:reset/op_forceload_remove with storage utils:reset fl

# 游戏区域（如果配置了）
execute if data storage utils:reset current.game run function utils:reset/forceload_remove_game
