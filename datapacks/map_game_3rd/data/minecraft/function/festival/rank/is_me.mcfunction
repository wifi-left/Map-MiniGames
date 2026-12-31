##
## 节日游戏：分数/剩余生命等于当前最高分的候选者打上 festival.win（执行者为候选玩家）
##
scoreboard players operation festival.rank.tmp board = @s number
execute if score festival.rank.max board = festival.rank.tmp board run tag @s add festival.win
