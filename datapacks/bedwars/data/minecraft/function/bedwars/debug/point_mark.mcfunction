# 定点工具：把一个标记实体对齐到方块角，读取坐标后输出并回收
# 先对齐执行位置，再把实体传送到该位置，保证 Pos 是整数方块坐标
execute at @s align xyz run tp @s ~ ~ ~
execute store result storage bedwars:debug point.x int 1 run data get entity @s Pos[0]
execute store result storage bedwars:debug point.y int 1 run data get entity @s Pos[1]
execute store result storage bedwars:debug point.z int 1 run data get entity @s Pos[2]
function minecraft:bedwars/debug/point_report with storage bedwars:debug point
kill @s
