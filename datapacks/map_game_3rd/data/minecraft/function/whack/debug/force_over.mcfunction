##
## 打地鼠：调试强制整场结算
##
execute unless score whack.state state matches 1..99 run return run tellraw @s ["§c[打地鼠调试] 当前没有进行中的对局。"]
tellraw @s ["§e[打地鼠调试] 强制结算当前对局。"]
function minecraft:whack/over/over
