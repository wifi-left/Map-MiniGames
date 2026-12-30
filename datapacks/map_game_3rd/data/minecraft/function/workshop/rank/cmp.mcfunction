##
## 工坊大师：统计严格优于当前档案的其他档案数量（执行者为其他档案 marker）
## 先比总积分，积分相同比完成最后一单的波次内用时
##
execute if entity @s[tag=workshop.currank] run return 0
execute if score workshop.cfg.bingo board matches 1 run return run function workshop/rank/cmp_bingo
scoreboard players operation workshop.rank.a board = @s workshop.score
scoreboard players operation workshop.rank.b board = @e[tag=workshop.currank,limit=1] workshop.score
execute if score workshop.rank.a board > workshop.rank.b board run scoreboard players add workshop.rank.cnt board 1
execute if score workshop.rank.a board = workshop.rank.b board run function workshop/rank/tie
