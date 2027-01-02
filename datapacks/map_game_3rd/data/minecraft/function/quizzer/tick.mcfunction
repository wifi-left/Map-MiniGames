##
## 方块问答王：每 tick 逻辑（由 map_main/main 在 quizzer.state 1.. 时调用）
##
execute unless score quizzer.state state matches 1..100 run return 0

# 换算显示秒数（向上取整）
function minecraft:quizzer/hud_time

# 状态 1：等待强制加载区域区块就绪后再建立档案与开局（避免传送当 tick 区块未加载导致名字/计分写入失败）
execute if score quizzer.state state matches 1 unless loaded -452 -62 419 run return 0
execute if score quizzer.state state matches 1 unless loaded -451 -59 433 run return 0
execute if score quizzer.state state matches 1 run return run function minecraft:quizzer/resetover

# 准备/出题/结算期间若已无在线参与者，直接进入最终结算
execute if score quizzer.state state matches 2..4 unless entity @a[team=quizzer,scores={quizzer.idx=0..}] run return run function minecraft:quizzer/over/over

execute if score quizzer.state state matches 2 run return run function minecraft:quizzer/tick_prepare
execute if score quizzer.state state matches 3 run return run function minecraft:quizzer/tick_question
execute if score quizzer.state state matches 4 run return run function minecraft:quizzer/tick_settle
execute if score quizzer.state state matches 100 run return run function minecraft:quizzer/tick_over
