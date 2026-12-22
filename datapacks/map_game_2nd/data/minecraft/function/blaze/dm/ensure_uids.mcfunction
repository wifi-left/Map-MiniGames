# 为本局双方玩家分配唯一编号，用于弹幕/苦力怕伤害归属
scoreboard players set blaze.dm.next blaze.dm.uid 0
execute as @a[team=blaze.team.a] run function minecraft:blaze/dm/assign_uid
execute as @a[team=blaze.team.b] run function minecraft:blaze/dm/assign_uid
