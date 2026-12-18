##
## 方块问答王：调试——强制结算整场（进入最终排名）
##
execute unless score quizzer.state state matches 1..99 run return run tellraw @s ["§c[方块问答王调试] 当前没有进行中的对局（state=",{"score":{"name":"quizzer.state","objective":"state"}},"）。"]
tellraw @s ["§a[方块问答王调试] 已强制结算整场。"]
function minecraft:quizzer/over/over
