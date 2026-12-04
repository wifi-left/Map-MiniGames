# 公共重置 API：forceload 分条执行（内部递归）
execute if score fr.i state >= fr.count state run return 0

# 本条 z 区块范围 [sc, ec]，夹在 c2z 以内
scoreboard players operation fr.sc state = fr.i state
scoreboard players operation fr.sc state *= fr.maxz state
scoreboard players operation fr.sc state += fr.c1z state
scoreboard players operation fr.ec state = fr.sc state
scoreboard players operation fr.ec state += fr.maxz state
scoreboard players remove fr.ec state 1
execute if score fr.ec state > fr.c2z state run scoreboard players operation fr.ec state = fr.c2z state

# 换成方块坐标：z1b = sc*16，z2b = ec*16+15
scoreboard players operation fr.z1b state = fr.sc state
scoreboard players operation fr.z1b state *= fr.k16 state
scoreboard players operation fr.z2b state = fr.ec state
scoreboard players operation fr.z2b state *= fr.k16 state
scoreboard players add fr.z2b state 15

data modify storage utils:reset fl.dim set from storage utils:reset fr.dim
execute store result storage utils:reset fl.x1 int 1 run scoreboard players get fr.sx1 state
execute store result storage utils:reset fl.z1 int 1 run scoreboard players get fr.z1b state
execute store result storage utils:reset fl.x2 int 1 run scoreboard players get fr.sx2 state
execute store result storage utils:reset fl.z2 int 1 run scoreboard players get fr.z2b state

execute if score fr.remove state matches 0 run function utils:reset/op_forceload with storage utils:reset fl
execute if score fr.remove state matches 1 run function utils:reset/op_forceload_remove with storage utils:reset fl

scoreboard players add fr.i state 1
function utils:reset/fr_next
