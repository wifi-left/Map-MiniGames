##
## 幽匿潜行：计算单个参与者名次（执行者为玩家）
##
tag @s add sculk.rank.cur
scoreboard players set sculk.rank.better board 0
scoreboard players operation sculk.gems.cur board = @s sculk.gems
scoreboard players operation sculk.order.cur board = @s sculk.order
execute as @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.rank.cur] run function minecraft:sculk/rank/cmp
scoreboard players operation @s sculk.rank = sculk.rank.better board
scoreboard players add @s sculk.rank 1
tag @s remove sculk.rank.cur
