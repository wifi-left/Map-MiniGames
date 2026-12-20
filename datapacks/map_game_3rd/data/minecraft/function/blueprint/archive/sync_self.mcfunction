##
## 蓝图筑造：把执行者玩家的完成数/完成用时同步到其档案 marker（执行者为玩家）
##
execute unless score @s blueprint.idx matches 1.. run return 0
scoreboard players operation blueprint.sync.idx board = @s blueprint.idx
scoreboard players operation blueprint.sync.done board = @s blueprint.done
scoreboard players operation blueprint.sync.time board = @s blueprint.time
execute in minecraft:overworld as @e[tag=blueprint.archive] if score @s blueprint.idx = blueprint.sync.idx board run function blueprint/archive/update
