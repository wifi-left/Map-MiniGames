
##
## 方块扫雷：调试——强制揭开指定格
## 用法：站在目标格上，或先指定执行位置：
##   /execute positioned <格子中心x> -62 <格子中心z> run function minecraft:sweeper/debug/reveal_here
##
execute unless score sweeper.state state matches 4 run return run tellraw @s ["\u00a7c[方块扫雷调试] 仅对局进行中（state=4）可强制揭开。"]
scoreboard players set sweeper.dbg.found board 0
execute positioned ~ ~ ~ as @e[tag=sweeper.cell,sort=nearest,limit=1,distance=..2] run scoreboard players set sweeper.dbg.found board 1
execute if score sweeper.dbg.found board matches 0 run return run tellraw @s ["\u00a7c[方块扫雷调试] 执行位置 2 格内没有雷区格子。"]
execute positioned ~ ~ ~ as @e[tag=sweeper.cell,sort=nearest,limit=1,distance=..2] at @s run function minecraft:sweeper/debug/reveal_force
