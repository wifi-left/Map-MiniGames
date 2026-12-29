##
## 记忆配对：调试强制整场结算
##
execute unless score memory.state state matches 1..99 run return run tellraw @s ["§c[记忆配对调试] 当前没有进行中的对局。"]
tellraw @s ["§e[记忆配对调试] 强制结算当前对局。"]
function minecraft:memory/over/over
