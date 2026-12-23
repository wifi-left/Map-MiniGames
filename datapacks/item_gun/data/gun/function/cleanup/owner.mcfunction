# 按枪手 UUID 移除其全部在飞弹丸（执行者=枪手）
execute store result score #gun.t0 temp run data get entity @s UUID[0]
execute store result score #gun.t1 temp run data get entity @s UUID[1]
execute store result score #gun.t2 temp run data get entity @s UUID[2]
execute store result score #gun.t3 temp run data get entity @s UUID[3]
execute as @e[tag=gun.projectile,type=marker] run function gun:cleanup/owner_check
return 1
