
##
## 方块扫雷：随机布雷（从所有非雷格子中随机挑选，不重复）
##
scoreboard players operation sweeper.gen.left board = sweeper.mines board
return run function minecraft:sweeper/gen/mine_loop
