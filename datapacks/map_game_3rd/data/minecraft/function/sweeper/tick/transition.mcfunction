
##
## 方块扫雷：回合间 3 秒过渡（展示下一位玩家）
##
scoreboard players remove sweeper.phase board 1
execute if score sweeper.phase board matches 1.. run return 0
return run function minecraft:sweeper/round/start
