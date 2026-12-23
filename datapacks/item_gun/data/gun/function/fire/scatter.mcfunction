# 散射行为档：按 scatter_count 与 scatter_angle 生成多枚带水平角度偏差的弹丸
scoreboard players set #gun.scount temp 3
execute unless data storage gun:shot {source:"api"} store result score #gun.scount temp run data get entity @s SelectedItem.components."minecraft:custom_data".gun_data.scatter_count
execute if data storage gun:shot {source:"api"} store result score #gun.scount temp run data get storage gun:shot params.scatter_count
execute if score #gun.scount temp matches ..0 run scoreboard players set #gun.scount temp 3
scoreboard players set #gun.sangle temp 10
execute unless data storage gun:shot {source:"api"} store result score #gun.sangle temp run data get entity @s SelectedItem.components."minecraft:custom_data".gun_data.scatter_angle
execute if data storage gun:shot {source:"api"} store result score #gun.sangle temp run data get storage gun:shot params.scatter_angle
execute if score #gun.sangle temp matches ..0 run scoreboard players set #gun.sangle temp 10

# 计算步长 = angle / (count-1)；count 为 1 时步长 0
scoreboard players set #gun.den temp 1
execute if score #gun.scount temp matches 2.. run scoreboard players operation #gun.den temp = #gun.scount temp
execute if score #gun.scount temp matches 2.. run scoreboard players remove #gun.den temp 1
scoreboard players operation #gun.step temp = #gun.sangle temp
scoreboard players operation #gun.step temp /= #gun.den temp

# 起始偏转 = -angle/2
scoreboard players set #gun.c2 temp 2
scoreboard players set #gun.cneg1 temp -1
scoreboard players operation #gun.yaw temp = #gun.sangle temp
scoreboard players operation #gun.yaw temp /= #gun.c2 temp
scoreboard players operation #gun.yaw temp *= #gun.cneg1 temp
execute if score #gun.scount temp matches ..1 run scoreboard players set #gun.yaw temp 0
scoreboard players set #gun.i temp 0
data modify storage gun:pellet yaw set value 0
execute if score #gun.i temp < #gun.scount temp run function gun:fire/scatter_loop
return 1
