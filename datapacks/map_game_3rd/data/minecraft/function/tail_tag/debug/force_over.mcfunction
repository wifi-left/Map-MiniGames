##
## 抢尾巴：调试强制结算
##
execute unless score tail_tag.state state matches 1..99 run return run tellraw @s ["§c[抢尾巴调试] 当前没有进行中的对局。"]
tellraw @s ["§e[抢尾巴调试] 强制结算当前对局。"]
function minecraft:tail_tag/over/over
