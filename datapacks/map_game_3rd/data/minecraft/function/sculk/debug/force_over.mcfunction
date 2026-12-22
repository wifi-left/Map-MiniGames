##
## 幽匿潜行：调试强制结算
##
execute unless score sculk.state state matches 1..99 run return run tellraw @s ["§c[幽匿潜行调试] 当前没有进行中的对局。"]
tellraw @s ["§e[幽匿潜行调试] 强制结算当前对局。"]
function minecraft:sculk/over/over
