##
## 激流回旋：调试强制结算
##
execute unless score riptide.state state matches 1..99 run return run tellraw @s ["§c[激流回旋调试] 当前没有进行中的对局。"]
tellraw @s ["§e[激流回旋调试] 强制结算当前对局。"]
function minecraft:riptide/over/over
