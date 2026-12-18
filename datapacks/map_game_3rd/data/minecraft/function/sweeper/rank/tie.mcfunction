
##
## 方块扫雷：同分时比较总用时，其他档案用时更短则计入更优数量
##
scoreboard players operation sweeper.rank.a board = @s sweeper.time
scoreboard players operation sweeper.rank.b board = @e[tag=sweeper.currank,limit=1] sweeper.time
execute if score sweeper.rank.a board < sweeper.rank.b board run scoreboard players add sweeper.rank.cnt board 1
