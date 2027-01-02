##
## 方块问答王：调试——重置当前题所有玩家的回答状态并重新发放回答物品
##
execute unless score quizzer.state state matches 3 run return run tellraw @s ["§c[方块问答王调试] 当前不在答题阶段（state=",{"score":{"name":"quizzer.state","objective":"state"}},"），无法重置回答状态。"]
tag @a[team=quizzer,scores={quizzer.idx=0..}] remove quizzer.answered
scoreboard players set @a[team=quizzer,scores={quizzer.idx=0..}] quizzer.ans 0
scoreboard players set @a[team=quizzer,scores={quizzer.idx=0..}] quizzer.qscore 0
scoreboard players set quizzer.resp.done board 0
function minecraft:quizzer/item/clear_all
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run function minecraft:quizzer/item/give_self
tellraw @s ["§a[方块问答王调试] 已重置本题回答状态并重新发放回答物品。"]
