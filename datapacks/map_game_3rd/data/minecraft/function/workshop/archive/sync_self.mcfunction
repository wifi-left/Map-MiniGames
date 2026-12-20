##
## 工坊大师：把执行者玩家的完成数/完成用时同步到其档案 marker（执行者为玩家）
##
execute unless score @s workshop.idx matches 1.. run return 0
scoreboard players operation workshop.sync.idx board = @s workshop.idx
scoreboard players operation workshop.sync.done board = @s workshop.done
scoreboard players operation workshop.sync.score board = @s workshop.score
scoreboard players operation workshop.sync.time board = @s workshop.time
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.sync.idx board run function workshop/archive/update
