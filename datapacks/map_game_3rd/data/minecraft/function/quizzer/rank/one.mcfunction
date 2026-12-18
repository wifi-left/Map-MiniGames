##
## 方块问答王：计算单个档案的竞争名次（执行者为档案 marker）
## 名次 = 1 + 总分严格高于自己的档案数量
##
scoreboard players operation quizzer.rank.curtotal board = @s quizzer.total
scoreboard players set quizzer.rank.cnt board 0
execute as @e[tag=quizzer.marker] run function minecraft:quizzer/rank/cmp
scoreboard players operation @s quizzer.rank = quizzer.rank.cnt board
scoreboard players add @s quizzer.rank 1
