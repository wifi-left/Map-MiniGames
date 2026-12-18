
##
## 方块扫雷：0 格自动扩散循环
## 反复处理所有已揭开但尚未扩散的 0 格，直到没有新的 0 格可扩散。
##
execute as @e[tag=sweeper.cell,tag=sweeper.rev,tag=sweeper.zero,tag=!sweeper.exp] run function minecraft:sweeper/flood/cell
execute if entity @e[tag=sweeper.cell,tag=sweeper.rev,tag=sweeper.zero,tag=!sweeper.exp] run function minecraft:sweeper/flood/run
