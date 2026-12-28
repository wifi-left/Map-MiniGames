##
## 抢尾巴：持有时间等于当前最高分的候选者打上 tail_tag.win（执行者为候选玩家）
##
scoreboard players operation tail_tag.tmp board = @s number
execute if score tail_tag.max board = tail_tag.tmp board run tag @s add tail_tag.win
