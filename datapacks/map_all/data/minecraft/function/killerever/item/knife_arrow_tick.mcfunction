##
## 密室杀手：飞刀 arrow 每 tick 检测（粒子/线段命中/inGround/射程）
##
scoreboard players operation killer.uid temp = @s park.uuid
particle minecraft:dust{color:16777215,scale:0.4} ~ ~ ~ 0 0 0 0 1 normal @a
# 读取上一 tick 坐标与当前坐标（放大 100 倍）
scoreboard players operation kf.bx temp = @s killer.knife.x
scoreboard players operation kf.by temp = @s killer.knife.y
scoreboard players operation kf.bz temp = @s killer.knife.z
execute store result score kf.ax temp run data get entity @s Pos[0] 100
execute store result score kf.ay temp run data get entity @s Pos[1] 100
execute store result score kf.az temp run data get entity @s Pos[2] 100
# 本 tick 飞行向量 D = 当前位置 - 上一 tick 位置
scoreboard players operation kf.dx temp = kf.ax temp
scoreboard players operation kf.dx temp -= kf.bx temp
scoreboard players operation kf.dy temp = kf.ay temp
scoreboard players operation kf.dy temp -= kf.by temp
scoreboard players operation kf.dz temp = kf.az temp
scoreboard players operation kf.dz temp -= kf.bz temp
# len2 = |D|^2
scoreboard players operation kf.len2 temp = kf.dx temp
scoreboard players operation kf.len2 temp *= kf.dx temp
scoreboard players operation kf.t1 temp = kf.dy temp
scoreboard players operation kf.t1 temp *= kf.dy temp
scoreboard players operation kf.len2 temp += kf.t1 temp
scoreboard players operation kf.t1 temp = kf.dz temp
scoreboard players operation kf.t1 temp *= kf.dz temp
scoreboard players operation kf.len2 temp += kf.t1 temp
# 对附近玩家做线段命中判定（排除投掷者）
execute as @a[gamemode=adventure,distance=..8] unless score @s park.uuid = killer.uid temp run function minecraft:killerever/item/knife_arrow_check
execute if entity @a[tag=killer.knife.hit] run return run function minecraft:killerever/item/knife_hit_end
execute if data entity @s {inGround:1b} run return run function minecraft:killerever/item/knife_miss
scoreboard players remove @s PSTJ 1
execute if score @s PSTJ matches ..0 run return run function minecraft:killerever/item/knife_miss
# 记录本 tick 坐标作为下一 tick 的线段起点
scoreboard players operation @s killer.knife.x = kf.ax temp
scoreboard players operation @s killer.knife.y = kf.ay temp
scoreboard players operation @s killer.knife.z = kf.az temp
