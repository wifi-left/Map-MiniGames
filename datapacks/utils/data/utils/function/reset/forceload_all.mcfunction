# 公共重置 API：给源区域和目标区域加 forceload（自动分条，每条 ≤256 区块）
data modify storage utils:reset fr.dim set from storage utils:reset current.copy.source_dimension
execute store result storage utils:reset fr.x1 int 1 run data get storage utils:reset current.copy.source_min[0]
execute store result storage utils:reset fr.z1 int 1 run data get storage utils:reset current.copy.source_min[2]
execute store result storage utils:reset fr.x2 int 1 run data get storage utils:reset current.copy.source_max[0]
execute store result storage utils:reset fr.z2 int 1 run data get storage utils:reset current.copy.source_max[2]
function utils:reset/forceload_add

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
data modify storage utils:reset fr.dim set from storage utils:reset current.copy.dest_dimension
execute store result storage utils:reset fr.x1 int 1 run scoreboard players get utils.reset.fx state
execute store result storage utils:reset fr.z1 int 1 run scoreboard players get utils.reset.fz state
execute store result storage utils:reset fr.x2 int 1 run scoreboard players get utils.reset.ex state
execute store result storage utils:reset fr.z2 int 1 run scoreboard players get utils.reset.ez state
function utils:reset/forceload_add

# 游戏区域（清场盒子的并集）也要加载
execute if data storage utils:reset current.game run function utils:reset/forceload_game
