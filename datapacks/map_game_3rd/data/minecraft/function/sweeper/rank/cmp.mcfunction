
##
## 方块扫雷：统计严格优于当前档案（sweeper.currank）的其他档案数量
## 执行者为被比较的其他档案 marker
##
execute if entity @s[tag=sweeper.currank] run return 0
scoreboard players operation sweeper.rank.a board = @s sweeper.total
scoreboard players operation sweeper.rank.b board = @e[tag=sweeper.currank,limit=1] sweeper.total
execute if score sweeper.rank.a board > sweeper.rank.b board run scoreboard players add sweeper.rank.cnt board 1
execute if score sweeper.rank.a board = sweeper.rank.b board run function minecraft:sweeper/rank/tie
