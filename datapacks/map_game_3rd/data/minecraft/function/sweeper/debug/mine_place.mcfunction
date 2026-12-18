
##
## 方块扫雷：调试——设置当前格为地雷并重算数字（执行者为格子 marker）
##
execute if entity @s[tag=sweeper.mine] run return run tellraw @a ["\u00a7e[方块扫雷调试] 该格已经是地雷。"]
tag @s add sweeper.mine
scoreboard players add sweeper.mines board 1
scoreboard players remove sweeper.safe_total board 1
function minecraft:sweeper/gen/count_all
tellraw @a ["\u00a7a[方块扫雷调试] 已将该格设为地雷并重算周围数字。"]
