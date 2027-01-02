##
## 方块问答王：应用当前题目的核心状态（答案、随机选项排列、计时、重置作答、发放物品、更新最高分、置状态 3）
##
# 读取题库中原始正确选项下标，再随机选择一种选项排列并重算正确答案位置与展示/播报数据
execute store result score quizzer.orig.ans board run data get storage quizzer:cur data.ans
execute if score quizzer.orig.ans board matches ..0 run scoreboard players set quizzer.orig.ans board 1
execute if score quizzer.orig.ans board matches 5.. run scoreboard players set quizzer.orig.ans board 4
execute store result score quizzer.perm board run random value 0..23
function minecraft:quizzer/state/shuffle
execute if score quizzer.cur.ans board matches ..0 run scoreboard players set quizzer.cur.ans board 1
execute if score quizzer.cur.ans board matches 5.. run scoreboard players set quizzer.cur.ans board 4

# 速度分阈值（按本次配置的限时计算）
scoreboard players set quizzer.tmp.2 board 2
scoreboard players set quizzer.tmp.3 board 3
scoreboard players set quizzer.tmp.4 board 4
scoreboard players set quizzer.tmp.5 board 5
scoreboard players operation quizzer.th.80 board = quizzer.cfg.limit board
scoreboard players operation quizzer.th.80 board *= quizzer.tmp.4 board
scoreboard players operation quizzer.th.80 board /= quizzer.tmp.5 board
scoreboard players operation quizzer.th.60 board = quizzer.cfg.limit board
scoreboard players operation quizzer.th.60 board *= quizzer.tmp.3 board
scoreboard players operation quizzer.th.60 board /= quizzer.tmp.5 board
scoreboard players operation quizzer.th.40 board = quizzer.cfg.limit board
scoreboard players operation quizzer.th.40 board *= quizzer.tmp.2 board
scoreboard players operation quizzer.th.40 board /= quizzer.tmp.5 board
scoreboard players operation quizzer.th.20 board = quizzer.cfg.limit board
scoreboard players operation quizzer.th.20 board /= quizzer.tmp.5 board

scoreboard players operation quizzer.time board = quizzer.cfg.limit board
function minecraft:quizzer/hud_time

# 重置本题作答状态
tag @a[team=quizzer] remove quizzer.answered
scoreboard players set @a[team=quizzer,scores={quizzer.idx=0..}] quizzer.ans 0
scoreboard players set @a[team=quizzer,scores={quizzer.idx=0..}] quizzer.qscore 0
scoreboard players set quizzer.resp.active board 0
scoreboard players set quizzer.resp.done board 0
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run scoreboard players add quizzer.resp.active board 1

# 重新发放回答物品
function minecraft:quizzer/item/clear_all
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run function minecraft:quizzer/item/give_self

# 最高分（含已离场档案）
scoreboard players set quizzer.top board 0
execute as @e[tag=quizzer.marker] if score @s quizzer.total > quizzer.top board run scoreboard players operation quizzer.top board = @s quizzer.total

scoreboard players set quizzer.state state 3
