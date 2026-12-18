##
## 方块问答王：消耗 C 回答物品（绿色）提交选项 C
##
advancement revoke @s only minecraft:quizzer/ans_c
execute unless score quizzer.state state matches 3 run return 0
execute unless entity @s[tag=quizzer.play] run return 0
execute if entity @s[tag=quizzer.answered] run return 0
tag @s add quizzer.answered
scoreboard players set @s quizzer.ans 3
function minecraft:quizzer/answer/commit
