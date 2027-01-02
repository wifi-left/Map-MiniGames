##
## 方块问答王：整场结算（归档、排名、展示，5 秒后回大厅/派对下一局）
##
execute if score quizzer.state state matches 100 run return 0
scoreboard players set quizzer.state state 100
scoreboard players operation quizzer.time board = quizzer.cfg.over board
function minecraft:quizzer/hud_time
function minecraft:quizzer/item/clear_all

# 移除本题临时标签并归档在线参与者总分（离线/离场档案保留此前总分）
tag @a[team=quizzer,scores={quizzer.idx=0..}] remove quizzer.answered
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run function minecraft:quizzer/state/archive_self

# 展示区与排名
function minecraft:quizzer/display/over
function minecraft:quizzer/rank/calc

# 小游戏派对积分：按最终名次发放（前 5 名依次 5/4/3/2/1，并列同名次）
execute as @a[team=quizzer,scores={quizzer.idx=0..,quizzer.rank=1},tag=play.total] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=quizzer,scores={quizzer.idx=0..,quizzer.rank=2},tag=play.total] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=quizzer,scores={quizzer.idx=0..,quizzer.rank=3},tag=play.total] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=quizzer,scores={quizzer.idx=0..,quizzer.rank=4},tag=play.total] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=quizzer,scores={quizzer.idx=0..,quizzer.rank=5},tag=play.total] run function minecraft:small_games/total/win_score {score:1}

title @a[team=quizzer] title {text:"游戏结束",color:"gold",bold:true}
title @a[team=quizzer] subtitle {text:"方块问答王",color:"gold"}
tellraw @a[team=quizzer] ["§e你将在 §c5s §e后返回等候大厅。"]
