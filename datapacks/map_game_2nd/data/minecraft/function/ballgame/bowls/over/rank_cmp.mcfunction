# 统计分数严格高于 A 的玩家数量
execute if score @s bowl.score > bowl.rank.as temp run scoreboard players add bowl.rank.ar temp 1
