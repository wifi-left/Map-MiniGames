# 公共重置 API：给源区域和目标区域加 forceload
# 游戏区域与目标区域同 x/z，目标区域的 forceload 已经覆盖游戏区域
data modify storage utils:reset fl.dim set from storage utils:reset current.copy.source_dimension
execute store result storage utils:reset fl.x1 int 1 run data get storage utils:reset current.copy.source_min[0]
execute store result storage utils:reset fl.z1 int 1 run data get storage utils:reset current.copy.source_min[2]
execute store result storage utils:reset fl.x2 int 1 run data get storage utils:reset current.copy.source_max[0]
execute store result storage utils:reset fl.z2 int 1 run data get storage utils:reset current.copy.source_max[2]
function utils:reset/op_forceload with storage utils:reset fl

# 目标区域 = dest.min + 源区域 x/z 尺寸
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
function utils:reset/op_forceload with storage utils:reset fl

# 游戏区域（清场盒子的并集）也要加载
execute if data storage utils:reset current.game run function utils:reset/forceload_game
