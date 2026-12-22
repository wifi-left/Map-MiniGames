# 找出本轮最小距离（执行者为单个玩家球）
execute if score @s bowl.dist < bowl.sc.best temp run scoreboard players operation bowl.sc.best temp = @s bowl.dist
