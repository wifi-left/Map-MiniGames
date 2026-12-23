# 执行本 tick 剩余的 0.5 格子步
execute if entity @s if score #gun.steps temp matches 1.. if function gun:projectile/step run return 0
scoreboard players remove #gun.steps temp 1
execute if entity @s if score #gun.steps temp matches 1.. run function gun:projectile/move_loop
return 1
