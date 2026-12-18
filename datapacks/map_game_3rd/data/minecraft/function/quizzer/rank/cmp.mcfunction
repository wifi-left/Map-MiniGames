##
## 方块问答王：比较当前档案（quizzer.rank.curtotal）与其他档案总分，统计严格高于当前档案的数量
## 执行者为被比较的其他档案 marker
##
scoreboard players operation quizzer.rank.a board = @s quizzer.total
execute if score quizzer.rank.a board > quizzer.rank.curtotal board run scoreboard players add quizzer.rank.cnt board 1
