
##
## 方块扫雷：调试——强制揭开执行者格（不重排雷位；首次会先计算数字）
##
execute unless entity @s[tag=sweeper.cell] run return 0
execute if entity @s[tag=sweeper.rev] run return run tellraw @a ["\u00a7e[方块扫雷调试] 该格已揭开。"]
execute if entity @s[tag=sweeper.flag] run return run tellraw @a ["\u00a7e[方块扫雷调试] 该格已插旗，跳过。"]
execute if score sweeper.first board matches 1 run function minecraft:sweeper/gen/count_all
execute if score sweeper.first board matches 1 run scoreboard players set sweeper.first board 0
execute if entity @s[tag=sweeper.mine] run return run function minecraft:sweeper/round/hit_mine
function minecraft:sweeper/reveal/apply
execute if entity @s[tag=sweeper.zero] run function minecraft:sweeper/flood/run
execute if score sweeper.revealed board >= sweeper.safe_total board run function minecraft:sweeper/round/complete
