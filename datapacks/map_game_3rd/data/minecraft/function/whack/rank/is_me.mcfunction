##
## 打地鼠：总分等于当前最高分的候选者打上 whack.win（执行者为候选玩家）
##
scoreboard players operation whack.rank.tmp board = @s number
execute if score whack.rank.max board = whack.rank.tmp board run tag @s add whack.win
