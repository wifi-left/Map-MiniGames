
##
## 方块扫雷：随机布雷循环
##
execute if score sweeper.gen.left board matches ..0 run return 0
execute as @e[tag=sweeper.cell,tag=!sweeper.mine,sort=random,limit=1] run tag @s add sweeper.mine
scoreboard players remove sweeper.gen.left board 1
return run function minecraft:sweeper/gen/mine_loop
