##
## 蓝图筑造：对账档案 marker 与当前波次玩家（准备/过渡阶段每 tick，由 tick.mcfunction 调用）
## 1) active 档案对应玩家已不在波次（离场/掉线）：停用档案并清空其建造台（成绩保留）
## 2) 已掉线重连但档案已停用且仍带建造台槽位的玩家：移出本波并转旁观
##
execute in minecraft:overworld as @e[tag=blueprint.archive,scores={blueprint.active=1}] run function blueprint/tick/marker_online
execute in minecraft:overworld as @a[team=blueprint,scores={blueprint.slot=0..15}] run function blueprint/tick/prune
