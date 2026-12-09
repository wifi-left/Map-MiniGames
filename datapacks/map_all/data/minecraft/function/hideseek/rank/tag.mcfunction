##
## 躲猫猫：排行榜 —— 给 CP 等于当前最高值的候选人打 top 标签（以玩家为 @s）
##
execute if score @s hide.cp = hide.rank.max board run tag @s add hide.rank.top
