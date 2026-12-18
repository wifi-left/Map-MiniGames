##
## 方块问答王：玩家中途离场（/trigger hub 等，由 player:cleartags 调用）
## 每次提交答案时总分已同步到档案 marker；这里再次归档并退出当前对局
## 档案 marker 保留，仍参与最终排名
##
execute unless score quizzer.state state matches 2..99 run return 0
execute unless entity @s[tag=quizzer.play] run return 0
function minecraft:quizzer/state/archive_self
tag @s remove quizzer.play
tag @s remove quizzer.answered
function minecraft:quizzer/item/clear_self
