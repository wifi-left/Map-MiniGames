##
## 方块问答王：提交答案后的锁定、计分与反馈（执行者为玩家）
##
function minecraft:quizzer/item/clear_self

# 速度分：答对得 1 分，按提交瞬间剩余时间比例升档到 5 分
scoreboard players set @s quizzer.qscore 0
execute if score @s quizzer.ans = quizzer.cur.ans board if score quizzer.time board matches 1.. run scoreboard players set @s quizzer.qscore 1
execute if score @s quizzer.ans = quizzer.cur.ans board if score quizzer.time board > quizzer.th.20 board run scoreboard players set @s quizzer.qscore 2
execute if score @s quizzer.ans = quizzer.cur.ans board if score quizzer.time board > quizzer.th.40 board run scoreboard players set @s quizzer.qscore 3
execute if score @s quizzer.ans = quizzer.cur.ans board if score quizzer.time board > quizzer.th.60 board run scoreboard players set @s quizzer.qscore 4
execute if score @s quizzer.ans = quizzer.cur.ans board if score quizzer.time board > quizzer.th.80 board run scoreboard players set @s quizzer.qscore 5

scoreboard players operation @s quizzer.total += @s quizzer.qscore
execute if score @s quizzer.total > quizzer.top board run scoreboard players operation quizzer.top board = @s quizzer.total
function minecraft:quizzer/state/archive_self
function minecraft:quizzer/display/status

tellraw @a[team=quizzer] [{"selector":"@s","color":"yellow"}," §7已提交答案。"]
execute at @s run playsound minecraft:ui.button.click player @s ~ ~ ~ 1 1.2 1
title @s actionbar [{"text":"已提交答案","color":"green"},{"text":" | 当前总分 ","color":"gray"},{"score":{"name":"@s","objective":"quizzer.total"},"color":"yellow"}]
