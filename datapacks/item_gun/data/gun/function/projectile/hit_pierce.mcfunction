# 穿透档：对本次查询内全部可命中目标各结算一次，弹丸继续飞行
execute as @e[tag=gun.ok] at @s run function gun:hit/apply
tag @e[tag=gun.ok] remove gun.ok
return 1
