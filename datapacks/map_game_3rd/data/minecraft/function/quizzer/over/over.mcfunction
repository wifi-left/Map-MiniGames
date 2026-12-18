##
## 方块问答王：整场结算（归档、排名、展示，5 秒后回大厅/派对下一局）
##
execute if score quizzer.state state matches 100 run return 0
scoreboard players set quizzer.state state 100
scoreboard players operation quizzer.time board = quizzer.cfg.over board
function minecraft:quizzer/hud_time
function minecraft:quizzer/item/clear_all

# 移除本题临时标签并归档在线参与者总分（离线/离场档案保留此前总分）
tag @a[tag=quizzer.play] remove quizzer.answered
execute as @a[tag=quizzer.play] run function minecraft:quizzer/state/archive_self

# 展示区与排名
function minecraft:quizzer/display/over
function minecraft:quizzer/rank/calc

title @a[team=quizzer] title {text:"游戏结束",color:"gold",bold:true}
title @a[team=quizzer] subtitle {text:"方块问答王",color:"gold"}
tellraw @a[team=quizzer] ["§e你将在 §c5s §e后返回等候大厅。"]
