##
## 记忆配对：总分等于当前最高分的候选者打上 memory.win（执行者为候选玩家）
##
scoreboard players operation memory.rank.tmp board = @s number
execute if score memory.rank.max board = memory.rank.tmp board run tag @s add memory.win
