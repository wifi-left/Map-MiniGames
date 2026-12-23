# 瞬时弹道循环：同一 tick 内推进直至命中/撞墙/超出距离/达到安全上限
tag @s add gun.current
scoreboard players set #gun.instant temp 0
execute if entity @s run function gun:projectile/instant_loop
execute if entity @s run tag @s remove gun.current
return 1
