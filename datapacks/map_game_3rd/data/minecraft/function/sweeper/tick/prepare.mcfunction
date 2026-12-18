
##
## 方块扫雷：开局 5 秒准备倒计时
##
scoreboard players remove sweeper.phase board 1
execute if score sweeper.phase board matches 1.. run return 0

function minecraft:sweeper/turn/bind_next
execute if score sweeper.turn.ok board matches 0 run return run function minecraft:sweeper/over/over
return run function minecraft:sweeper/round/start
