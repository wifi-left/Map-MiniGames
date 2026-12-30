##
## 工坊大师：推进队伍档案 marker 的共享订单进度（marker 执行；分值来自 workshop.tmp.add）
##
scoreboard players add @s workshop.done 1
scoreboard players operation @s workshop.score += workshop.tmp.add board
scoreboard players operation @s workshop.time = workshop.elapsed board
