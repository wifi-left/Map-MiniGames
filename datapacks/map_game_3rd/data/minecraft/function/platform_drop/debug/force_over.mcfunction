##
## 掉落：调试强制结算
##
execute unless score platform_drop.state state matches 1..99 run return run tellraw @s ["§c[掉落调试] 当前没有进行中的对局。"]
tellraw @s ["§e[掉落调试] 强制结算当前对局。"]
function minecraft:platform_drop/over/over
