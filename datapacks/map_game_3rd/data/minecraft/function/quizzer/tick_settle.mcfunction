##
## 方块问答王：每题结算展示（1 秒后下一题或进入最终排名）
##
scoreboard players remove quizzer.time board 1
execute if score quizzer.time board matches 1.. run return 0
execute if score quizzer.qno board >= quizzer.total_q board run return run function minecraft:quizzer/over/over
function minecraft:quizzer/round/next
