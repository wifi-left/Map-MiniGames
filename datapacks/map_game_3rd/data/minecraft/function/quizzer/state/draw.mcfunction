##
## 方块问答王：本场随机抽题（AI 配额 = floor(总题数 / cfg.ai_div)，默认 1/4，且保证 AI ≤ MC）
## MC 组 = MC 原版题 + MAP 地图常识题；结果按抽取顺序写入 storage quizzer:state selected
##
scoreboard players operation quizzer.total_q board = quizzer.count board
data modify storage quizzer:state selected set value []

# AI 配额 = min(floor(total / ai_div), floor(total / 2))；余下为 MC 配额
scoreboard players set quizzer.tmp.2 board 2
scoreboard players operation quizzer.draw.rem_ai board = quizzer.total_q board
scoreboard players operation quizzer.draw.rem_ai board /= quizzer.cfg.ai_div board
scoreboard players operation quizzer.tmp.half board = quizzer.total_q board
scoreboard players operation quizzer.tmp.half board /= quizzer.tmp.2 board
execute if score quizzer.draw.rem_ai board > quizzer.tmp.half board run scoreboard players operation quizzer.draw.rem_ai board = quizzer.tmp.half board
scoreboard players operation quizzer.draw.rem_mc board = quizzer.total_q board
scoreboard players operation quizzer.draw.rem_mc board -= quizzer.draw.rem_ai board

scoreboard players set quizzer.draw.pos board 0
function minecraft:quizzer/state/draw_loop
