##
## 工坊大师：计算单个档案 marker 的竞争名次（执行者为档案 marker）
##
tag @s add workshop.currank
scoreboard players set workshop.rank.cnt board 0
execute in minecraft:overworld as @e[tag=workshop.archive,tag=!workshop.pending] run function workshop/rank/cmp
scoreboard players operation @s workshop.rank = workshop.rank.cnt board
scoreboard players add @s workshop.rank 1
tag @s remove workshop.currank
