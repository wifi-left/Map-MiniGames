# 记录当前开球状态：球的位置与朝向（执行者为球）
execute store result storage minecraft:temp football_serve.x double 0.01 run data get entity @s Pos[0] 100
execute store result storage minecraft:temp football_serve.y double 0.01 run data get entity @s Pos[1] 100
execute store result storage minecraft:temp football_serve.z double 0.01 run data get entity @s Pos[2] 100
execute store result storage minecraft:temp football_serve.yaw double 1 run data get entity @s Rotation[0]
execute store result storage minecraft:temp football_serve.pitch double 1 run data get entity @s Rotation[1]
