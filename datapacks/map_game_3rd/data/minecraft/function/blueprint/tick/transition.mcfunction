##
## 蓝图筑造：波次间 5 秒过渡，结束后开始下一波或进入最终结算
##
scoreboard players remove blueprint.phase board 1
execute if score blueprint.phase board matches 1.. run return 0

# 过渡期间若下一波玩家全部离场，尝试从队列补位
execute unless entity @a[team=blueprint,scores={blueprint.slot=0..15}] run function blueprint/queue/prepare_batch
execute if entity @a[team=blueprint,scores={blueprint.slot=0..15}] run return run function blueprint/wave/start
return run function blueprint/over/over
