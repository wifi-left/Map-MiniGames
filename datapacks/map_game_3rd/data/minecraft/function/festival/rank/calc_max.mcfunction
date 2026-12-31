##
## 节日游戏：把候选者分数/剩余生命读入临时值并刷新最高分（执行者为候选玩家）
##
scoreboard players operation festival.rank.tmp board = @s number
scoreboard players operation festival.rank.max board > festival.rank.tmp board
