# 为本局双方玩家分配唯一编号并生成追踪 marker（弹幕/苦力怕伤害归属、放置物归属与离场清理通用）
scoreboard players set blaze.dm.next blaze.dm.uid 0
execute as @a[team=blaze.team.a] run function minecraft:blaze/dm/assign_uid
execute as @a[team=blaze.team.b] run function minecraft:blaze/dm/assign_uid
