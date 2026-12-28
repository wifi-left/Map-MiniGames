##
## 工坊大师：把执行者玩家对应档案 marker 标记为在场并同步工坊槽位
## 波次正式开始的上场玩家在此登记 played 并移除 pending（此后计入排名）
##
execute unless score @s workshop.idx matches 1.. run return 0
tag @s add workshop.played
scoreboard players operation workshop.sync.idx board = @s workshop.idx
scoreboard players operation workshop.sync.slot board = @s workshop.slot
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.sync.idx board run scoreboard players set @s workshop.active 1
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.sync.idx board run scoreboard players operation @s workshop.slot = workshop.sync.slot board
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.sync.idx board run tag @s remove workshop.pending
