##
## 方块问答王：题目进行中每 tick（统计作答、倒计时、超时/全员答完判定）
##
# 清理地上的回答物品，并给未作答且缺失物品的玩家补发四件回答物品
function minecraft:quizzer/item/kill_drops
execute as @a[team=quizzer,scores={quizzer.idx=0..},tag=!quizzer.answered] run function minecraft:quizzer/item/ensure_self

scoreboard players set quizzer.resp.active board 0
scoreboard players set quizzer.resp.done board 0
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run scoreboard players add quizzer.resp.active board 1
execute as @a[team=quizzer,scores={quizzer.idx=0..},tag=quizzer.answered] run scoreboard players add quizzer.resp.done board 1

execute if score quizzer.resp.active board matches ..0 run return run function minecraft:quizzer/over/over
execute if score quizzer.resp.done board >= quizzer.resp.active board run return run function minecraft:quizzer/round/settle

scoreboard players remove quizzer.time board 1
execute if score quizzer.time board matches ..0 run return run function minecraft:quizzer/round/settle
