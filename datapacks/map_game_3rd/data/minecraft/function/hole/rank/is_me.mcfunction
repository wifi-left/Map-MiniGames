##
## 洞洞墙：剩余生命分等于当前最高分的候选者打上 hole.win（执行者为候选玩家）
##
scoreboard players operation hole.rank.tmp board = @s number
execute if score hole.rank.max board = hole.rank.tmp board run tag @s add hole.win
