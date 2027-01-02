##
## 节奏回响：分配唯一档案下标循环（每轮处理一名未分配玩家）
##
execute unless entity @a[team=rhythm,tag=rhythm.alive,tag=!rhythm.ordered] run return 0
execute as @a[team=rhythm,tag=rhythm.alive,tag=!rhythm.ordered,limit=1] run function minecraft:rhythm/state/assign_idx
return run function minecraft:rhythm/state/assign_loop
