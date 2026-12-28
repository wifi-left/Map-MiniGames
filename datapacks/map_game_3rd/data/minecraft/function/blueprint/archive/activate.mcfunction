##
## 蓝图筑造：把执行者玩家对应档案 marker 标记为在场并同步建造台槽位
## 波次正式开始的上场玩家在此登记 played 并移除 pending（此后计入排名）
##
execute unless score @s blueprint.idx matches 1.. run return 0
tag @s add blueprint.played
scoreboard players operation blueprint.sync.idx board = @s blueprint.idx
scoreboard players operation blueprint.sync.slot board = @s blueprint.slot
execute in minecraft:overworld as @e[tag=blueprint.archive] if score @s blueprint.idx = blueprint.sync.idx board run scoreboard players set @s blueprint.active 1
execute in minecraft:overworld as @e[tag=blueprint.archive] if score @s blueprint.idx = blueprint.sync.idx board run scoreboard players operation @s blueprint.slot = blueprint.sync.slot board
execute in minecraft:overworld as @e[tag=blueprint.archive] if score @s blueprint.idx = blueprint.sync.idx board run tag @s remove blueprint.pending
