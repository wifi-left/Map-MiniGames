# 玩家离场/掉线后的遗留清理（执行者=该玩家的追踪 marker，不依赖离场玩家实体/标签/物品）
execute unless entity @s[type=marker,tag=blaze.owner.track] run return 0
scoreboard players operation tmp.blaze.owner board = @s blaze.dm.owner
# 清理该玩家已发射的弹幕、召唤的苦力怕
execute in killerworld as @e[type=item_display,tag=dm.bullet] if score @s blaze.dm.owner = tmp.blaze.owner board run function minecraft:blaze/dm/bullet/remove
execute in killerworld as @e[type=creeper,tag=dm.creeper] if score @s blaze.dm.owner = tmp.blaze.owner board run kill @s
# 清理该玩家放置的路障/减速陷阱 marker 与对应方块
execute in killerworld as @e[tag=blaze.place.barricade] if score @s blaze.dm.owner = tmp.blaze.owner board at @s if block ~ ~ ~ oak_planks run setblock ~ ~ ~ air
execute in killerworld as @e[tag=blaze.place.trap] if score @s blaze.dm.owner = tmp.blaze.owner board at @s if block ~ ~ ~ cobweb run setblock ~ ~ ~ air
execute in killerworld as @e[tag=blaze.place] if score @s blaze.dm.owner = tmp.blaze.owner board run kill @s
# 移除追踪 marker 自身
scoreboard players reset @s blaze.dm.owner
kill @s
