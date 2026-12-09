##
## 躲猫猫：排行榜 —— 单个候选人的 CP 参与“最大值”比较（以玩家为 @s）
##
execute if score @s hide.cp > hide.rank.max board run scoreboard players operation hide.rank.max board = @s hide.cp
