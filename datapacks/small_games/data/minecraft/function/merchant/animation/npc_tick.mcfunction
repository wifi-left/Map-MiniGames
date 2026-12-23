## 商贾传奇：棋盘 NPC 待机动画（只动 Pose.Head，不改位置与身体朝向）
# 每 4 tick 变化一次，周期 16 tick；使用生成时随机分配的相位
scoreboard players add @s merchant.npc.age 1
execute if score @s merchant.npc.age matches 16.. run scoreboard players set @s merchant.npc.age 0
execute if score @s merchant.npc.age matches 0 run data merge entity @s {Pose:{Head:[0f,25f,0f]}}
execute if score @s merchant.npc.age matches 4 run data merge entity @s {Pose:{Head:[0f,0f,0f]}}
execute if score @s merchant.npc.age matches 8 run data merge entity @s {Pose:{Head:[0f,-25f,0f]}}
execute if score @s merchant.npc.age matches 12 run data merge entity @s {Pose:{Head:[0f,0f,0f]}}
# 低频头顶粒子（每 20~30 tick 一次）
scoreboard players remove @s merchant.npc.pt 1
execute if score @s merchant.npc.pt matches ..0 run function minecraft:merchant/animation/npc_pt
