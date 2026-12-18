
##
## 方块扫雷：为所有参与者档案随机分配轮转顺序 0..pcount-1
##
tag @e[tag=sweeper.player] remove sweeper.ordered
tag @e[tag=sweeper.player] remove sweeper.pick
scoreboard players set sweeper.alloc board 0
return run function minecraft:sweeper/turn/assign_loop
