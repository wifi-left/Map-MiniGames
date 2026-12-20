##
## 蓝图筑造：把执行者玩家对应档案 marker 标记为在场并同步建造台槽位
##
execute unless score @s blueprint.idx matches 1.. run return 0
scoreboard players operation blueprint.sync.idx board = @s blueprint.idx
scoreboard players operation blueprint.sync.slot board = @s blueprint.slot
execute in minecraft:overworld as @e[tag=blueprint.archive] if score @s blueprint.idx = blueprint.sync.idx board run scoreboard players set @s blueprint.active 1
execute in minecraft:overworld as @e[tag=blueprint.archive] if score @s blueprint.idx = blueprint.sync.idx board run scoreboard players operation @s blueprint.slot = blueprint.sync.slot board
