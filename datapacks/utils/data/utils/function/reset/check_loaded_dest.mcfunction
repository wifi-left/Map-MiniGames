# 公共重置 API：收尾前等待完整目标粘贴盒 min/max 角点加载完成
data modify storage utils:reset chk.dim set from storage utils:reset current.copy.dest_dimension

execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.cx0 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.cy0 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.cz0 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

execute store result storage utils:reset chk.x int 1 run scoreboard players get utils.reset.cx1 state
execute store result storage utils:reset chk.y int 1 run scoreboard players get utils.reset.cy1 state
execute store result storage utils:reset chk.z int 1 run scoreboard players get utils.reset.cz1 state
execute store result score utils.reset.ret state run function utils:reset/is_loaded with storage utils:reset chk
execute if score utils.reset.ret state matches 0 run return 0

scoreboard players set utils.reset.ready state 1
