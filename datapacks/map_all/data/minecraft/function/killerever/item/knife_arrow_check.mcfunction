##
## 密室杀手：飞刀线段命中判定（@s 为候选玩家，kf.* 为飞刀本 tick 数据）
## 用飞刀上一 tick 位置到当前位置的线段做点—线段距离检测，避免高速漏判
## 命中半径 1.2 格（坐标放大 100 倍，阈值 1.2^2 * 100^2 = 14400）
##
execute if entity @a[tag=killer.knife.hit] run return 0
# 玩家胸口坐标（脚上 1.2 格）
execute store result score kf.px temp run data get entity @s Pos[0] 100
execute store result score kf.py temp run data get entity @s Pos[1] 100
scoreboard players add kf.py temp 120
execute store result score kf.pz temp run data get entity @s Pos[2] 100
# P = 玩家胸口 - 飞刀上一 tick 位置
scoreboard players operation kf.rx temp = kf.px temp
scoreboard players operation kf.rx temp -= kf.bx temp
scoreboard players operation kf.ry temp = kf.py temp
scoreboard players operation kf.ry temp -= kf.by temp
scoreboard players operation kf.rz temp = kf.pz temp
scoreboard players operation kf.rz temp -= kf.bz temp
# dot = P·D
scoreboard players operation kf.dot temp = kf.rx temp
scoreboard players operation kf.dot temp *= kf.dx temp
scoreboard players operation kf.t1 temp = kf.ry temp
scoreboard players operation kf.t1 temp *= kf.dy temp
scoreboard players operation kf.dot temp += kf.t1 temp
scoreboard players operation kf.t1 temp = kf.rz temp
scoreboard players operation kf.t1 temp *= kf.dz temp
scoreboard players operation kf.dot temp += kf.t1 temp
# t100 = clamp(dot * 100 / len2, 0, 100)
scoreboard players set kf.c100 temp 100
scoreboard players set kf.t100 temp 0
execute if score kf.dot temp matches 1.. unless score kf.len2 temp matches 0 run scoreboard players operation kf.t100 temp = kf.dot temp
execute if score kf.t100 temp matches 1.. run scoreboard players operation kf.t100 temp *= kf.c100 temp
execute if score kf.t100 temp matches 1.. run scoreboard players operation kf.t100 temp /= kf.len2 temp
execute if score kf.t100 temp matches 101.. run scoreboard players set kf.t100 temp 100
# 最近点投影 q = D * t100 / 100
scoreboard players operation kf.qx temp = kf.dx temp
scoreboard players operation kf.qx temp *= kf.t100 temp
scoreboard players operation kf.qx temp /= kf.c100 temp
scoreboard players operation kf.qy temp = kf.dy temp
scoreboard players operation kf.qy temp *= kf.t100 temp
scoreboard players operation kf.qy temp /= kf.c100 temp
scoreboard players operation kf.qz temp = kf.dz temp
scoreboard players operation kf.qz temp *= kf.t100 temp
scoreboard players operation kf.qz temp /= kf.c100 temp
# 距离向量 = P - q，求距离平方
scoreboard players operation kf.rx temp -= kf.qx temp
scoreboard players operation kf.ry temp -= kf.qy temp
scoreboard players operation kf.rz temp -= kf.qz temp
scoreboard players operation kf.d2 temp = kf.rx temp
scoreboard players operation kf.d2 temp *= kf.rx temp
scoreboard players operation kf.t1 temp = kf.ry temp
scoreboard players operation kf.t1 temp *= kf.ry temp
scoreboard players operation kf.d2 temp += kf.t1 temp
scoreboard players operation kf.t1 temp = kf.rz temp
scoreboard players operation kf.t1 temp *= kf.rz temp
scoreboard players operation kf.d2 temp += kf.t1 temp
execute if score kf.d2 temp matches ..14400 run function minecraft:killerever/item/knife_hit
