##
## 阳光守卫战：战斗阶段装置每 tick 逻辑（所有装置冷却递减并按类型行动）
##
# 清理上一 tick 可能残留的临时目标标记
tag @e[tag=sunward.z.tgt] remove sunward.z.tgt
tag @e[tag=sunward.z.hit] remove sunward.z.hit
tag @e[tag=sunward.damaged] remove sunward.damaged
tag @e[tag=sunward.z.c1] remove sunward.z.c1
tag @e[tag=sunward.z.c2] remove sunward.z.c2
tag @e[tag=sunward.z.c3] remove sunward.z.c3
execute as @e[tag=sunward.device] at @s run function minecraft:sunward/tower/tick_one
