##
## 采蜜大作战：强制结算当前对局
##
execute unless score finder.state state matches 1..99 run return run tellraw @s ["§c[采蜜大作战调试] 当前没有进行中的对局。"]
tellraw @s ["§e[采蜜大作战调试] 强制结算当前对局。"]
function minecraft:finder/collect/over
