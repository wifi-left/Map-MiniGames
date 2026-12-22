##
## 掉落：计算单个参与者名次（执行者为玩家）
##
tag @s add platform_drop.rank.cur
scoreboard players set platform_drop.rank.better board 0
scoreboard players operation platform_drop.score.cur board = @s platform_drop.score
execute as @a[tag=platform_drop.play,tag=!platform_drop.rank.cur] run function minecraft:platform_drop/rank/cmp
scoreboard players operation @s platform_drop.rank = platform_drop.rank.better board
scoreboard players add @s platform_drop.rank 1
tag @s remove platform_drop.rank.cur
