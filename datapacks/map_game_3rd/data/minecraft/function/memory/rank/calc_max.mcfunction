##
## 记忆配对：把候选者总分读入临时值并刷新最高分（执行者为候选玩家）
##
scoreboard players operation memory.rank.tmp board = @s number
scoreboard players operation memory.rank.max board > memory.rank.tmp board
