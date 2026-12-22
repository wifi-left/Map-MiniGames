# 找出最高分（执行者为单个玩家）
execute if score @s bowl.score > bowl.top temp run scoreboard players operation bowl.top temp = @s bowl.score
