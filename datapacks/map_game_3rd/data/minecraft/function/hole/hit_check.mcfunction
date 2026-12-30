##
## 洞洞墙：区域判定（撞墙）——执行者 = 存活玩家 @s
## 使用玩家真实包围盒与墙体做数学重叠判定：
##  - 判定在真实包围盒（宽 0.6、高 1.8）基础上四周各放宽 0.1 格：有效半宽 0.2、有效高度 1.6
##  - x 方向覆盖列 floor(x-0.2)..floor(x+0.2)（最多 2 列）
##  - y 方向覆盖行 floor(y+0.1)..floor(y+1.7)（最多 2 行）
##  - z 方向墙体厚 1 与玩家有效 z 半宽 0.2 重叠（wall.z ∈ (pz-1.2, pz+0.2)）
## 任一重叠墙格为实心即命中；浮点 ×100 后加 1000000 整除 100 再减 10000 实现负数向下取整。
##
execute if score @s number matches 1.. run return 0

execute store result score hole.tmp.px100 temp run data get entity @s Pos[0] 100
execute store result score hole.tmp.py100 temp run data get entity @s Pos[1] 100
execute store result score hole.tmp.pz4 temp run data get entity @s Pos[2] 400

# z 重叠：墙格占 [wall.z, wall.z+1]，有效玩家 z 占 [pz-0.2, pz+0.2]（四周放宽 0.1）
scoreboard players set hole.tmp.c480 temp 480
scoreboard players operation hole.tmp.lo temp = hole.tmp.pz4 temp
scoreboard players operation hole.tmp.lo temp -= hole.tmp.c480 temp
scoreboard players set hole.tmp.c80 temp 80
scoreboard players operation hole.tmp.hi temp = hole.tmp.pz4 temp
scoreboard players operation hole.tmp.hi temp += hole.tmp.c80 temp
execute unless score hole.wall.z board > hole.tmp.lo temp run return 0
execute unless score hole.wall.z board < hole.tmp.hi temp run return 0

# 数学取整常量（放宽 0.1：半宽 0.2、底部 +0.1、顶部 +1.7）
scoreboard players set hole.tmp.c20 temp 20
scoreboard players set hole.tmp.c100 temp 100
scoreboard players set hole.tmp.c10 temp 10
scoreboard players set hole.tmp.c170 temp 170
scoreboard players set hole.tmp.c1000000 temp 1000000
scoreboard players set hole.tmp.c10000 temp 10000

# x 覆盖范围：floor(px-0.2) 与 floor(px+0.2)
scoreboard players operation hole.tmp.xmin temp = hole.tmp.px100 temp
scoreboard players operation hole.tmp.xmin temp -= hole.tmp.c20 temp
scoreboard players operation hole.tmp.xmin temp += hole.tmp.c1000000 temp
scoreboard players operation hole.tmp.xmin temp /= hole.tmp.c100 temp
scoreboard players operation hole.tmp.xmin temp -= hole.tmp.c10000 temp
scoreboard players operation hole.tmp.xmax temp = hole.tmp.px100 temp
scoreboard players operation hole.tmp.xmax temp += hole.tmp.c20 temp
scoreboard players operation hole.tmp.xmax temp += hole.tmp.c1000000 temp
scoreboard players operation hole.tmp.xmax temp /= hole.tmp.c100 temp
scoreboard players operation hole.tmp.xmax temp -= hole.tmp.c10000 temp

# 映射到列号 ix = floor(x)+731（9 列：1..9，x -730..-722），夹到 1..9；完全不重叠则返回
scoreboard players set hole.tmp.c731 temp 731
scoreboard players operation hole.tmp.ixmin temp = hole.tmp.xmin temp
scoreboard players operation hole.tmp.ixmin temp += hole.tmp.c731 temp
scoreboard players operation hole.tmp.ixmax temp = hole.tmp.xmax temp
scoreboard players operation hole.tmp.ixmax temp += hole.tmp.c731 temp
execute if score hole.tmp.ixmin temp matches ..0 run scoreboard players set hole.tmp.ixmin temp 1
execute if score hole.tmp.ixmax temp matches 10.. run scoreboard players set hole.tmp.ixmax temp 9
execute unless score hole.tmp.ixmin temp matches ..9 run return 0
execute unless score hole.tmp.ixmax temp matches 1.. run return 0

# y 覆盖范围：floor(py+0.1) 与 floor(py+1.7)
scoreboard players operation hole.tmp.ymin temp = hole.tmp.py100 temp
scoreboard players operation hole.tmp.ymin temp += hole.tmp.c10 temp
scoreboard players operation hole.tmp.ymin temp += hole.tmp.c1000000 temp
scoreboard players operation hole.tmp.ymin temp /= hole.tmp.c100 temp
scoreboard players operation hole.tmp.ymin temp -= hole.tmp.c10000 temp
scoreboard players operation hole.tmp.ymax temp = hole.tmp.py100 temp
scoreboard players operation hole.tmp.ymax temp += hole.tmp.c170 temp
scoreboard players operation hole.tmp.ymax temp += hole.tmp.c1000000 temp
scoreboard players operation hole.tmp.ymax temp /= hole.tmp.c100 temp
scoreboard players operation hole.tmp.ymax temp -= hole.tmp.c10000 temp

# 映射到行号 iy = floor(y)+54，夹到 1..5；完全不重叠则返回
scoreboard players set hole.tmp.c54 temp 54
scoreboard players operation hole.tmp.iymin temp = hole.tmp.ymin temp
scoreboard players operation hole.tmp.iymin temp += hole.tmp.c54 temp
scoreboard players operation hole.tmp.iymax temp = hole.tmp.ymax temp
scoreboard players operation hole.tmp.iymax temp += hole.tmp.c54 temp
execute if score hole.tmp.iymin temp matches ..0 run scoreboard players set hole.tmp.iymin temp 1
execute if score hole.tmp.iymax temp matches 6.. run scoreboard players set hole.tmp.iymax temp 5
execute unless score hole.tmp.iymin temp matches ..5 run return 0
execute unless score hole.tmp.iymax temp matches 1.. run return 0

# 行跨度（0..2），以及起始墙格编号 cell=(iymin-1)*9+ixmin
scoreboard players operation hole.tmp.rowspan temp = hole.tmp.iymax temp
scoreboard players operation hole.tmp.rowspan temp -= hole.tmp.iymin temp
scoreboard players set hole.tmp.idx temp 0
scoreboard players operation hole.tmp.idx temp = hole.tmp.iymin temp
scoreboard players remove hole.tmp.idx temp 1
scoreboard players set hole.tmp.c9 temp 9
scoreboard players operation hole.tmp.idx temp *= hole.tmp.c9 temp
scoreboard players operation hole.tmp.idx temp += hole.tmp.ixmin temp

# 逐行检查（最多 3 行；每行最多 2 列，由 check_row 处理）
function minecraft:hole/check_row
execute if score @s number matches 1.. run return 0
scoreboard players operation hole.tmp.idx temp += hole.tmp.c9 temp
execute if score hole.tmp.rowspan temp matches 1.. run function minecraft:hole/check_row
execute if score @s number matches 1.. run return 0
scoreboard players operation hole.tmp.idx temp += hole.tmp.c9 temp
execute if score hole.tmp.rowspan temp matches 2.. run function minecraft:hole/check_row
