##
## 方块问答王：消耗 A 回答物品（红色）提交选项 A
##
advancement revoke @s only minecraft:quizzer/ans_a
execute unless score quizzer.state state matches 3 run return 0
execute unless entity @s[team=quizzer,scores={quizzer.idx=0..}] run return 0
execute if entity @s[tag=quizzer.answered] run return 0
tag @s add quizzer.answered
scoreboard players set @s quizzer.ans 1
function minecraft:quizzer/answer/commit
