
##
## 方块扫雷：随机顺序分配循环
##
execute if score sweeper.alloc board >= sweeper.pcount board run return 0
execute as @e[tag=sweeper.player,tag=!sweeper.ordered,sort=random,limit=1] run tag @s add sweeper.pick
scoreboard players operation @e[tag=sweeper.player,tag=sweeper.pick,limit=1] sweeper.order = sweeper.alloc board
tag @e[tag=sweeper.player,tag=sweeper.pick] add sweeper.ordered
tag @e[tag=sweeper.player,tag=sweeper.pick] remove sweeper.pick
scoreboard players add sweeper.alloc board 1
return run function minecraft:sweeper/turn/assign_loop
