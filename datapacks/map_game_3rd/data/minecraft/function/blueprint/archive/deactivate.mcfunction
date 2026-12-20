##
## 蓝图筑造：把执行者玩家对应档案 marker 标记为不在场
##
execute unless score @s blueprint.idx matches 1.. run return 0
scoreboard players operation blueprint.sync.idx board = @s blueprint.idx
execute in minecraft:overworld as @e[tag=blueprint.archive] if score @s blueprint.idx = blueprint.sync.idx board run scoreboard players set @s blueprint.active 0
