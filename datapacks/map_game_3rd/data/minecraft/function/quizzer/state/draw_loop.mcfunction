##
## 方块问答王：抽题循环（拒绝重复，按随机顺序满足 AI ≤ MC 配额）
##
execute if score quizzer.draw.pos board >= quizzer.total_q board run return 0

# 决定本步抽 MC 组（0）还是 AI 组（1）；两边都还有配额时 50% 随机
scoreboard players set quizzer.draw.ai board 0
execute if score quizzer.draw.rem_mc board matches ..0 run scoreboard players set quizzer.draw.ai board 1
execute if score quizzer.draw.rem_ai board matches ..0 run scoreboard players set quizzer.draw.ai board 0
execute if score quizzer.draw.rem_mc board matches 1.. if score quizzer.draw.rem_ai board matches 1.. store result score quizzer.draw.coin board run random value 0..1
execute if score quizzer.draw.rem_mc board matches 1.. if score quizzer.draw.rem_ai board matches 1.. if score quizzer.draw.coin board matches 1 run scoreboard players set quizzer.draw.ai board 1

# 在对应题库范围随机抽一个下标：MC 组 0..109（90 MC + 20 MAP），AI 组 110..149（40 AI）
execute if score quizzer.draw.ai board matches 0 store result score quizzer.rand board run random value 0..109
execute if score quizzer.draw.ai board matches 1 store result score quizzer.rand board run random value 110..149

function minecraft:quizzer/state/check_dup
execute if score quizzer.dup board matches 1 run return run function minecraft:quizzer/state/draw_loop

execute store result storage quizzer:temp rand.idx int 1 run scoreboard players get quizzer.rand board
data modify storage quizzer:state selected append from storage quizzer:temp rand.idx
scoreboard players add quizzer.draw.pos board 1
execute if score quizzer.draw.ai board matches 0 run scoreboard players remove quizzer.draw.rem_mc board 1
execute if score quizzer.draw.ai board matches 1 run scoreboard players remove quizzer.draw.rem_ai board 1
function minecraft:quizzer/state/draw_loop
