##
## 方块问答王：开始下一题（从已抽好的 selected 队列取出题目）
##
execute if score quizzer.qno board >= quizzer.total_q board run return run function minecraft:quizzer/over/over

data modify storage quizzer:cur idx set from storage quizzer:state selected[0]
data remove storage quizzer:state selected[0]
execute store result score quizzer.qidx board run data get storage quizzer:cur idx
function minecraft:quizzer/bank/select
scoreboard players add quizzer.qno board 1
function minecraft:quizzer/round/apply
