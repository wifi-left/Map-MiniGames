
##
## 方块扫雷：调试——强制整场结算
##
execute if score sweeper.state state matches 100 run return run tellraw @s ["\u00a7e[方块扫雷调试] 已经处于结算阶段。"]
execute unless score sweeper.state state matches 1..99 run return run tellraw @s ["\u00a7c[方块扫雷调试] 当前没有进行中的对局。"]
execute in minecraft:overworld run function minecraft:sweeper/over/over
tellraw @s ["\u00a7a[方块扫雷调试] 已强制整场结算。"]
