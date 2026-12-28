##
## 赛车：烟雾命中玩家（执行者=范围内对手 @s）
##
scoreboard players operation @s car.slow = car.cfg.slow.smoke board
tag @s remove car.slow.50
tag @s remove car.slow.40
tag @s add car.slow.50
effect give @s minecraft:blindness 4 0 true
title @s actionbar {"text":"被烟雾失明并减速 4 秒！","color":"gray","bold":true}
