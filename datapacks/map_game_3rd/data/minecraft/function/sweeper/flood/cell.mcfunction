
##
## 方块扫雷：扩散一个 0 格（执行者为 0 格 marker，位置=格子中心）
##
tag @s add sweeper.exp
execute at @s as @e[tag=sweeper.cell,tag=!sweeper.rev,tag=!sweeper.flag,distance=..1.5] at @s run function minecraft:sweeper/reveal/apply
