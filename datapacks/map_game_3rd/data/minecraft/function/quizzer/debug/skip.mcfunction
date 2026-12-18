##
## 方块问答王：调试——跳过当前阶段（准备→第1题；答题→结算；结算→下一题）
##
scoreboard players operation quizzer.dbg.state board = quizzer.state state
execute unless score quizzer.dbg.state board matches 2..4 run return run tellraw @s ["§c[方块问答王调试] 当前没有可跳过的阶段（state=",{"score":{"name":"quizzer.dbg.state","objective":"board"}},"）。"]
execute if score quizzer.dbg.state board matches 2 run function minecraft:quizzer/round/next
execute if score quizzer.dbg.state board matches 3 run function minecraft:quizzer/round/settle
execute if score quizzer.dbg.state board matches 4 if score quizzer.qno board >= quizzer.total_q board run function minecraft:quizzer/over/over
execute if score quizzer.dbg.state board matches 4 if score quizzer.qno board < quizzer.total_q board run function minecraft:quizzer/round/next
tellraw @s ["§a[方块问答王调试] 已跳过当前阶段。"]
