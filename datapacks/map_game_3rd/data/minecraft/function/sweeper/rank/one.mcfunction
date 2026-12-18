
##
## 方块扫雷：计算单个档案的竞争名次（执行者为档案 marker）
##
tag @s add sweeper.currank
scoreboard players set sweeper.rank.cnt board 0
execute as @e[tag=sweeper.player] run function minecraft:sweeper/rank/cmp
scoreboard players operation @s sweeper.rank = sweeper.rank.cnt board
scoreboard players add @s sweeper.rank 1
tag @s remove sweeper.currank
