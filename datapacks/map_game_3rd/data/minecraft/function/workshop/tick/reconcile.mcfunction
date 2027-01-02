##
## 工坊大师：对账档案 marker 与当前波次玩家（准备/过渡阶段每 tick，由 tick.mcfunction 调用）
## 1) active 档案对应玩家已不在波次（离场/掉线）：停用档案、复位展示并清理工坊（成绩保留）
## 2) 已掉线重连但档案已停用且仍带工坊槽位的玩家：移出本波、回收配方并转旁观
##
execute in minecraft:overworld as @e[tag=workshop.archive,scores={workshop.active=1}] run function workshop/tick/marker_online
execute in minecraft:overworld as @a[team=workshop,scores={workshop.slot=0..15}] run function workshop/tick/prune
