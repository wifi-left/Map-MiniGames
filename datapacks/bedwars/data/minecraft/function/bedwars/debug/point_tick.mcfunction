# 定点工具 tick：处理刚放下的标记实体
# 由 tick.mcfunction 调用；文件放在 debug 目录，避免和正常游戏逻辑混在一起
execute as @e[tag=bw.debug.point] at @s run function minecraft:bedwars/debug/point_mark
