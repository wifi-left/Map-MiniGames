##
## 采蜜大作战：计算单个参与者名次（执行者为玩家）
##
tag @s add finder.rank.cur
scoreboard players set finder.rank.better board 0
scoreboard players operation finder.score.cur board = @s finder.score
execute as @a[team=finder,scores={finder.score=-2147483648..},tag=!finder.rank.cur] run function minecraft:finder/collect/rank/cmp
scoreboard players operation @s finder.rank = finder.rank.better board
scoreboard players add @s finder.rank 1
tag @s remove finder.rank.cur
