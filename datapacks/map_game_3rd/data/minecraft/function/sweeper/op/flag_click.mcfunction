
##
## 方块扫雷：标记工具右键（执行者为刷怪蛋生成的交互 marker）
## 与揭开工具相同的 3D 距离匹配规则。
##
execute unless score sweeper.state state matches 4 run return 0
execute at @s as @e[tag=sweeper.cell,distance=..1.3,limit=1] at @s run function minecraft:sweeper/op/flag_cell
