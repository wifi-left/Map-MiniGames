##
## 方块问答王：清理上一场残留并初始化本场（保留 start 打上的 quizzer.play）
##
function minecraft:quizzer/display/clear
function minecraft:quizzer/item/kill_drops
function minecraft:quizzer/item/clear_all
execute in minecraft:overworld run kill @e[tag=quizzer.marker]

# 清理玩家本模块临时标签与计分（保留 quizzer.play）
tag @a remove quizzer.answered
scoreboard players reset @a quizzer.idx
scoreboard players reset @a quizzer.total
scoreboard players reset @a quizzer.ans
scoreboard players reset @a quizzer.qscore
scoreboard players reset @a quizzer.rank

# 清理共享数据与临时存储
data modify storage quizzer:state selected set value []
data remove storage quizzer:cur data
data remove storage quizzer:cur idx
data remove storage quizzer:cur disp
data remove storage quizzer:cur body_q
data remove storage quizzer:cur body_reveal
data remove storage quizzer:cur ordered_opts
data remove storage quizzer:cur ans_letter
data remove storage quizzer:cur ans_opt
function minecraft:quizzer/clean_temp
function minecraft:quizzer/reset_board

function minecraft:quizzer/resetover
