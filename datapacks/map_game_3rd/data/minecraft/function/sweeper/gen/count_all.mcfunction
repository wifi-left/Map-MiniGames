
##
## 方块扫雷：为所有雷区格子重算周围 8 格雷数
##
execute as @e[tag=sweeper.cell] at @s run function minecraft:sweeper/gen/count
