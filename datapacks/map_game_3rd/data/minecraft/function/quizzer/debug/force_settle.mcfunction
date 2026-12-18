##
## 方块问答王：调试——强制结算当前题（仅答题阶段）
##
execute unless score quizzer.state state matches 3 run return run tellraw @s ["§c[方块问答王调试] 当前不在答题阶段（state=",{"score":{"name":"quizzer.state","objective":"state"}},"），无法强制结算本题。"]
tellraw @s ["§a[方块问答王调试] 已强制结算当前题。"]
function minecraft:quizzer/round/settle
