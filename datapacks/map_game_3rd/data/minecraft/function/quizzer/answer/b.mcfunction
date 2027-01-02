##
## 方块问答王：消耗 B 回答物品（黄色）提交选项 B
##
advancement revoke @s only minecraft:quizzer/ans_b
execute unless score quizzer.state state matches 3 run return 0
execute unless entity @s[team=quizzer,scores={quizzer.idx=0..}] run return 0
execute if entity @s[tag=quizzer.answered] run return 0
tag @s add quizzer.answered
scoreboard players set @s quizzer.ans 2
function minecraft:quizzer/answer/commit
