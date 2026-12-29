##
## 洞洞墙：把候选者剩余生命分读入临时值并刷新最高分（执行者为候选玩家）
##
scoreboard players operation hole.rank.tmp board = @s number
scoreboard players operation hole.rank.max board > hole.rank.tmp board
