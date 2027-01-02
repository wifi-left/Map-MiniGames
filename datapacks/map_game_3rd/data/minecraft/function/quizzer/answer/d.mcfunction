##
## 方块问答王：消耗 D 回答物品（蓝色）提交选项 D
##
advancement revoke @s only minecraft:quizzer/ans_d
execute unless score quizzer.state state matches 3 run return 0
execute unless entity @s[team=quizzer,scores={quizzer.idx=0..}] run return 0
execute if entity @s[tag=quizzer.answered] run return 0
tag @s add quizzer.answered
scoreboard players set @s quizzer.ans 4
function minecraft:quizzer/answer/commit
