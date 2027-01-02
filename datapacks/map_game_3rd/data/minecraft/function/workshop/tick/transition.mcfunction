##
## 工坊大师：波次间 5 秒过渡，结束后开始下一波或进入最终结算
##
scoreboard players remove workshop.phase board 1
execute if score workshop.phase board matches 1.. run return 0

# 过渡期间若下一波玩家全部离场，尝试从队列补位
execute unless entity @a[team=workshop,scores={workshop.slot=0..15}] run function workshop/queue/prepare_batch
execute if entity @a[team=workshop,scores={workshop.slot=0..15}] run return run function workshop/wave/start
return run function workshop/over/over
