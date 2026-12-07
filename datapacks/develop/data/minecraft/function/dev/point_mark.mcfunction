##
## 定点工具：把标记实体对齐到方块角，读取坐标后输出并回收
## 先对齐执行位置，再把实体传送到该位置，保证 Pos 是整数方块坐标
##
execute at @s align xyz run tp @s ~ ~ ~
execute store result storage minecraft:temp dev_point.x int 1 run data get entity @s Pos[0]
execute store result storage minecraft:temp dev_point.y int 1 run data get entity @s Pos[1]
execute store result storage minecraft:temp dev_point.z int 1 run data get entity @s Pos[2]
function dev/point_report with storage minecraft:temp dev_point
kill @s
