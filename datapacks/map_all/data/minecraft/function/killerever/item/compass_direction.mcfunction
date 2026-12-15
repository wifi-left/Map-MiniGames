##
## 密室杀手：雷达方位（八方向，/compute 浮点提供器计算）
## 输入：@s=使用者，killer.compass.target=最近目标
## 输出：killer.dir.idx 1..8 = 前/前右/右/后右/后/后左/左/前左
## 原理：yaw(度) → 弧度后取 sin/cos，把目标相对向量投影到前轴 f 和右轴 r，再按 45° 扇区归类
##
data modify storage minecraft:killerever_radar self set from entity @s Pos
data modify storage minecraft:killerever_radar target set from entity @e[tag=killer.compass.target,limit=1] Pos
data modify storage minecraft:killerever_radar yaw set from entity @s Rotation[0]

# f = cos*dz - sin*dx，r = -(cos*dx + sin*dz)；×1000 后存成分数（/compute 会向下取整）
execute store result score killer.dir.f board run compute default float killerever:radar_f 1000
execute store result score killer.dir.r board run compute default float killerever:radar_r 1000

# 绝对值与阈值：|r|*1000 <= |f|*414 → 前后扇区；|f|*1000 <= |r|*414 → 左右扇区；否则斜向
scoreboard players operation killer.dir.af board = killer.dir.f board
scoreboard players set -1 temp -1
scoreboard players set 1000 temp 1000
scoreboard players set 414 temp 414
execute if score killer.dir.af board matches ..-1 run scoreboard players operation killer.dir.af board *= -1 temp
scoreboard players operation killer.dir.ar board = killer.dir.r board
scoreboard players set -1 temp -1
execute if score killer.dir.ar board matches ..-1 run scoreboard players operation killer.dir.ar board *= -1 temp
scoreboard players operation killer.dir.c1 board = killer.dir.ar board
scoreboard players operation killer.dir.c1 board *= 1000 temp
scoreboard players operation killer.dir.c2 board = killer.dir.af board
scoreboard players operation killer.dir.c2 board *= 414 temp
scoreboard players operation killer.dir.c3 board = killer.dir.af board
scoreboard players operation killer.dir.c3 board *= 1000 temp
scoreboard players operation killer.dir.c4 board = killer.dir.ar board
scoreboard players operation killer.dir.c4 board *= 414 temp

scoreboard players set killer.dir.idx board 1
# 前半球
execute if score killer.dir.f board matches 1.. run scoreboard players set killer.dir.idx board 1
execute if score killer.dir.f board matches 1.. if score killer.dir.c1 board > killer.dir.c2 board run scoreboard players set killer.dir.idx board 2
execute if score killer.dir.f board matches 1.. if score killer.dir.c1 board > killer.dir.c2 board if score killer.dir.r board matches ..-1 run scoreboard players set killer.dir.idx board 8
execute if score killer.dir.f board matches 1.. if score killer.dir.c3 board <= killer.dir.c4 board run scoreboard players set killer.dir.idx board 3
execute if score killer.dir.f board matches 1.. if score killer.dir.c3 board <= killer.dir.c4 board if score killer.dir.r board matches ..-1 run scoreboard players set killer.dir.idx board 7
# 后半球
execute if score killer.dir.f board matches ..0 run scoreboard players set killer.dir.idx board 5
execute if score killer.dir.f board matches ..0 if score killer.dir.c1 board > killer.dir.c2 board run scoreboard players set killer.dir.idx board 4
execute if score killer.dir.f board matches ..0 if score killer.dir.c1 board > killer.dir.c2 board if score killer.dir.r board matches ..-1 run scoreboard players set killer.dir.idx board 6
execute if score killer.dir.f board matches ..0 if score killer.dir.c3 board <= killer.dir.c4 board run scoreboard players set killer.dir.idx board 3
execute if score killer.dir.f board matches ..0 if score killer.dir.c3 board <= killer.dir.c4 board if score killer.dir.r board matches ..-1 run scoreboard players set killer.dir.idx board 7
