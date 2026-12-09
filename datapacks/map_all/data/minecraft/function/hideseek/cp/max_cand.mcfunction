##
## 躲猫猫：找出当前候选人的最高贡献值（结果写入 hide.cp.cut）
##
execute if score @s hide.cp > hide.cp.cut board run scoreboard players operation hide.cp.cut board = @s hide.cp
