##
## 方块问答王：整场清理（展示实体、掉落物、回答物品、玩家标签/计分、档案与共享板值）
##
function minecraft:quizzer/display/clear
function minecraft:quizzer/item/kill_drops
function minecraft:quizzer/item/clear_all
execute in minecraft:overworld run kill @e[tag=quizzer.marker]

tag @a remove quizzer.play
tag @a remove quizzer.answered
scoreboard players reset @a quizzer.idx
scoreboard players reset @a quizzer.total
scoreboard players reset @a quizzer.ans
scoreboard players reset @a quizzer.qscore
scoreboard players reset @a quizzer.rank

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

team modify quizzer friendlyFire false
team modify quizzer collisionRule never
execute in minecraft:overworld run forceload remove -452 419 -451 433
