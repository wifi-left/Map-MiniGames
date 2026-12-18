##
## 方块问答王：准备倒计时每 tick
##
scoreboard players remove quizzer.time board 1
execute if score quizzer.time board matches 1.. run return 0
function minecraft:quizzer/round/next
