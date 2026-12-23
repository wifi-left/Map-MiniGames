# 逐个生成散射弹丸
execute if score #gun.i temp >= #gun.scount temp run return 1
execute store result storage gun:pellet yaw int 1 run scoreboard players get #gun.yaw temp
function gun:fire/spawn_scatter_pellet with storage gun:pellet
scoreboard players operation #gun.yaw temp += #gun.step temp
scoreboard players add #gun.i temp 1
execute if score #gun.i temp < #gun.scount temp run function gun:fire/scatter_loop
return 1
