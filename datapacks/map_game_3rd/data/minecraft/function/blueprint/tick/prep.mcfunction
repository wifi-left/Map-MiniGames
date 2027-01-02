##
## 蓝图筑造：开局 5 秒准备倒计时
##
scoreboard players remove blueprint.phase board 1
execute if score blueprint.phase board matches 1.. run return 0

# 准备期间若第一波玩家全部离场，尝试从队列补位；仍无人则直接进入最终结算
execute unless entity @a[team=blueprint,scores={blueprint.slot=0..15}] run function blueprint/queue/prepare_batch
execute if entity @a[team=blueprint,scores={blueprint.slot=0..15}] run return run function blueprint/wave/start
return run function blueprint/over/over
