##
## 方块问答王：最终排名展示倒计时
##
scoreboard players remove quizzer.time board 1
execute if score quizzer.time board matches 1.. run return 0
function minecraft:quizzer/over/tp
