# 统计比当前玩家 A 更靠前的玩家数量
execute if score @s bowl.dist < bowl.sort.adist temp run scoreboard players add bowl.sort.arank temp 1
execute if score @s bowl.dist = bowl.sort.adist temp if score @s bowl.pid < bowl.sort.apid temp run scoreboard players add bowl.sort.arank temp 1
