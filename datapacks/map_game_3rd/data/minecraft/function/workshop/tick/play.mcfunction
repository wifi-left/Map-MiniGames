##
## 工坊大师：波次每 tick 逻辑（计时、掉线清理、冷却递减）
##
# 先对账：离场/掉线玩家停用档案并清理工坊；掉线重连但档案已停用且仍带槽位者移出波次（成绩保留）
execute in minecraft:overworld as @e[tag=workshop.archive,scores={workshop.active=1}] run function workshop/tick/marker_online
execute in minecraft:overworld as @a[team=workshop,scores={workshop.slot=0..15}] run function workshop/tick/prune

# 所有上场玩家都已离场/掉线：提前结束本波进入过渡
execute unless entity @a[team=workshop,scores={workshop.slot=0..15}] run return run function workshop/wave/end

scoreboard players add workshop.elapsed board 1
scoreboard players remove workshop.time board 1
execute if score workshop.time board matches ..0 run return run function workshop/wave/end

# 交付冷却递减（防止连点重复换单）
execute as @a[team=workshop,scores={workshop.slot=0..15,workshop.cd=1..}] run scoreboard players remove @s workshop.cd 1
