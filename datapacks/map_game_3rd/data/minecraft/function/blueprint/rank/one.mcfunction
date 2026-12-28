##
## 蓝图筑造：计算单个档案 marker 的竞争名次（执行者为档案 marker）
##
tag @s add blueprint.currank
scoreboard players set blueprint.rank.cnt board 0
execute in minecraft:overworld as @e[tag=blueprint.archive,tag=!blueprint.pending] run function blueprint/rank/cmp
scoreboard players operation @s blueprint.rank = blueprint.rank.cnt board
scoreboard players add @s blueprint.rank 1
tag @s remove blueprint.currank
