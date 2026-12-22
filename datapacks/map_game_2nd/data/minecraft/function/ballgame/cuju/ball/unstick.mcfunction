# 通用卡墙检测：先对齐当前方块中心修复碰撞盒贴墙；若仍在墙方块内则搜索最近空气格
execute at @s align xz positioned ~0.5 ~ ~0.5 run tp @s ~ ~ ~
execute at @s if function minecraft:ballgame/cuju/ball/in_wall run function minecraft:ballgame/cuju/ball/unstick_search