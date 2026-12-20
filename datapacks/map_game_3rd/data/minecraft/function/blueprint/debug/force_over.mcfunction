##
## 蓝图筑造：调试——强制结束整场并进入最终结算
##
execute if score blueprint.state state matches 100 run return run tellraw @s ["§e[蓝图筑造调试] 已处于最终结算阶段。"]
execute unless score blueprint.state state matches 1..99 run return run tellraw @s ["§c[蓝图筑造调试] 当前没有进行中的对局。"]
tellraw @a ["§e[蓝图筑造调试] 强制结束整场并进入最终结算。"]
function blueprint/over/over
