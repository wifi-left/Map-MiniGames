##
## 工坊大师：开局 5 秒准备倒计时
##
scoreboard players remove workshop.phase board 1
execute if score workshop.phase board matches 1.. run return 0

# 准备期间若第一波玩家全部离场，尝试从队列补位；仍无人则直接进入最终结算
execute unless entity @a[team=workshop,scores={workshop.slot=0..15}] run function workshop/queue/prepare_batch
execute if entity @a[team=workshop,scores={workshop.slot=0..15}] run return run function workshop/wave/start
return run function workshop/over/over
