##
## 阳光守卫战：僵尸沿路线 Motion 推进（执行者 = 僵尸 @s）
## 路点间为轴对齐直线段：读取 data.sunward.tx/ty/tz（千分之一格），三轴都在容差内则推进路点，
## 否则按单轴以当前速度写入 Motion 每 tick 位移。
##
execute store result score #sunward.px temp run data get entity @s Pos[0] 1000
execute store result score #sunward.py temp run data get entity @s Pos[1] 1000
execute store result score #sunward.pz temp run data get entity @s Pos[2] 1000
execute store result score #sunward.d.tx temp run data get entity @s data.sunward.tx
execute store result score #sunward.d.ty temp run data get entity @s data.sunward.ty
execute store result score #sunward.d.tz temp run data get entity @s data.sunward.tz
scoreboard players operation #sunward.dx temp = #sunward.d.tx temp
scoreboard players operation #sunward.dx temp -= #sunward.px temp
scoreboard players operation #sunward.dy temp = #sunward.d.ty temp
scoreboard players operation #sunward.dy temp -= #sunward.py temp
scoreboard players operation #sunward.dz temp = #sunward.d.tz temp
scoreboard players operation #sunward.dz temp -= #sunward.pz temp

# 到达当前路点（三轴容差 250 = 0.25 格）：推进下一路点
execute if score #sunward.dx temp matches -250..250 if score #sunward.dy temp matches -250..250 if score #sunward.dz temp matches -250..250 run return run function minecraft:sunward/zombie/arrive

# 选择移动轴：优先 x，其次 z，最后 y（路点均为轴对齐段，未到达时至少有一轴超出容差）
scoreboard players set #sunward.axis temp 1
execute if score #sunward.dx temp matches -250..250 run scoreboard players set #sunward.axis temp 2
execute if score #sunward.dx temp matches -250..250 if score #sunward.dz temp matches -250..250 run scoreboard players set #sunward.axis temp 3

# 计算有符号速度（千分之一格/tick；slow 已在 zspd 中折算）
execute store result score #sunward.d.zspd temp run data get entity @s data.sunward.zspd
execute store result score #sunward.d.zboost temp run data get entity @s data.sunward.zboost
scoreboard players operation #sunward.vspd temp = #sunward.d.zspd temp
execute if score #sunward.d.zboost temp matches 1.. run scoreboard players operation #sunward.vspd temp *= sunward.c.3 board
execute if score #sunward.d.zboost temp matches 1.. run scoreboard players operation #sunward.vspd temp /= sunward.c.2 board
scoreboard players set #sunward.vx temp 0
scoreboard players set #sunward.vy temp 0
scoreboard players set #sunward.vz temp 0
execute if score #sunward.axis temp matches 1 if score #sunward.dx temp matches 1.. run scoreboard players operation #sunward.vx temp = #sunward.vspd temp
execute if score #sunward.axis temp matches 1 if score #sunward.dx temp matches ..-1 run scoreboard players operation #sunward.vx temp = #sunward.vspd temp
execute if score #sunward.axis temp matches 1 if score #sunward.dx temp matches ..-1 run scoreboard players operation #sunward.vx temp *= sunward.neg1 board
execute if score #sunward.axis temp matches 2 if score #sunward.dz temp matches 1.. run scoreboard players operation #sunward.vz temp = #sunward.vspd temp
execute if score #sunward.axis temp matches 2 if score #sunward.dz temp matches ..-1 run scoreboard players operation #sunward.vz temp = #sunward.vspd temp
execute if score #sunward.axis temp matches 2 if score #sunward.dz temp matches ..-1 run scoreboard players operation #sunward.vz temp *= sunward.neg1 board
execute if score #sunward.axis temp matches 3 if score #sunward.dy temp matches 1.. run scoreboard players operation #sunward.vy temp = #sunward.vspd temp
execute if score #sunward.axis temp matches 3 if score #sunward.dy temp matches ..-1 run scoreboard players operation #sunward.vy temp = #sunward.vspd temp
execute if score #sunward.axis temp matches 3 if score #sunward.dy temp matches ..-1 run scoreboard players operation #sunward.vy temp *= sunward.neg1 board

# 朝向随移动方向变化（yaw：0=南(+Z)，90=西(-X)，180=北(-Z)，-90=东(+X)）
execute if score #sunward.vx temp matches 1.. run data merge entity @s {Rotation:[-90f,0f]}
execute if score #sunward.vx temp matches ..-1 run data merge entity @s {Rotation:[90f,0f]}
execute if score #sunward.vz temp matches 1.. run data merge entity @s {Rotation:[0f,0f]}
execute if score #sunward.vz temp matches ..-1 run data merge entity @s {Rotation:[180f,0f]}

execute store result entity @s Motion[0] double 0.001 run scoreboard players get #sunward.vx temp
execute store result entity @s Motion[1] double 0.001 run scoreboard players get #sunward.vy temp
execute store result entity @s Motion[2] double 0.001 run scoreboard players get #sunward.vz temp
