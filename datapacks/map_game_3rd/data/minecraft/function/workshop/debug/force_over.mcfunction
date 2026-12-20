##
## 工坊大师：调试——强制结束整场并进入最终结算
##
execute if score workshop.state state matches 100 run return run tellraw @s ["§e[工坊大师调试] 已处于最终结算阶段。"]
execute unless score workshop.state state matches 1..99 run return run tellraw @s ["§c[工坊大师调试] 当前没有进行中的对局。"]
tellraw @a ["§e[工坊大师调试] 强制结束整场并进入最终结算。"]
function workshop/over/over
