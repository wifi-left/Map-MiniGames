# 公共重置 API：给完整目标粘贴盒加 forceload（复制完成后给 setup 使用）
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
