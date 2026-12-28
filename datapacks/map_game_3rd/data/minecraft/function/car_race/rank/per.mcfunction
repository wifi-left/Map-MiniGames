##
## 赛车：未完赛玩家进度：刷新当前最高进度 car.rank.max
##
scoreboard players operation car.tmp.p temp = @s car.rank
scoreboard players operation car.rank.max board > car.tmp.p temp
