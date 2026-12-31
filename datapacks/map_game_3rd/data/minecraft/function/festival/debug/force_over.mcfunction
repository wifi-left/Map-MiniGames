##
## 节日游戏：调试强制整场结算
##
execute unless score festival.state state matches 1..99 run return run tellraw @s ["§c[节日游戏调试] 当前没有进行中的对局。"]
tellraw @s ["§e[节日游戏调试] 强制结算当前对局。"]
function minecraft:festival/over/over
