
##
## 方块扫雷：揭开工具右键（执行者为刷怪蛋生成的交互 marker）
## 刷怪蛋 marker 生成在点击方块面相邻方块的中心/底部：顶面点击时位于格子上方 1 格，
## 侧面点击时位于相邻格；据此以 3D 距离 <=1.3 选取唯一雷区格子（相邻非活跃格距离 sqrt(2)≈1.414 不命中）。
##
execute unless score sweeper.state state matches 4 run return 0
execute at @s as @e[tag=sweeper.cell,distance=..1.3,limit=1] at @s run function minecraft:sweeper/op/reveal_cell
