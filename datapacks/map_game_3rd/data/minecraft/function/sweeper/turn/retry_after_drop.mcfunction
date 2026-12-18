
##
## 方块扫雷：跳过离线档案后继续尝试下一个轮转位置
##
scoreboard players add sweeper.turn.tried board 1
scoreboard players add sweeper.slot board 1
execute if score sweeper.slot board >= sweeper.pcount board run scoreboard players set sweeper.slot board 0
return run function minecraft:sweeper/turn/try
