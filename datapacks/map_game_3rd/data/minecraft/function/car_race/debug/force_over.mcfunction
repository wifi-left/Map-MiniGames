##
## 赛车：调试强制结算
##
execute unless score car.state state matches 1..99 run return run tellraw @s ["§c[赛车调试] 当前没有进行中的对局。"]
tellraw @s ["§e[赛车调试] 强制结算当前对局。"]
function minecraft:car_race/over/over
