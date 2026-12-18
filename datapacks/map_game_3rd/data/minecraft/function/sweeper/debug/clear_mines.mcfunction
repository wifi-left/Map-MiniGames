
##
## 方块扫雷：调试——清除全部地雷（便于用 mine_here 逐格指定雷位）
##
execute unless score sweeper.state state matches 4 run return run tellraw @s ["\u00a7c[方块扫雷调试] 仅对局进行中（state=4）可清空雷位。"]
execute in minecraft:overworld run tag @e[tag=sweeper.cell,tag=sweeper.mine] remove sweeper.mine
scoreboard players set sweeper.mines board 0
scoreboard players operation sweeper.safe_total board = sweeper.size board
scoreboard players operation sweeper.safe_total board *= sweeper.size board
execute in minecraft:overworld run function minecraft:sweeper/gen/count_all
tellraw @s ["\u00a7a[方块扫雷调试] 已清除全部地雷（safe_total=size²），可用 mine_here 指定新雷位。"]
