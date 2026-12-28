##
## 抢尾巴：把候选者持有时间读入临时值并刷新最高分（执行者为候选玩家）
##
scoreboard players operation tail_tag.tmp board = @s number
scoreboard players operation tail_tag.max board > tail_tag.tmp board
