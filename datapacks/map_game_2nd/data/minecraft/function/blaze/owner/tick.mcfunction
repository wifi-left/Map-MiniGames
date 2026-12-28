# 每 tick 刷新在线追踪标记，并清理已离场/掉线玩家遗留的放置物、弹幕与苦力怕
# 执行者不限（由 blaze/tick 调用）
execute in killerworld run tag @e[type=marker,tag=blaze.owner.track] remove blaze.owner.online
execute as @a[tag=blaze.player] run function minecraft:blaze/owner/mark_online
execute in killerworld as @e[type=marker,tag=blaze.owner.track,tag=!blaze.owner.online] at @s run function minecraft:blaze/leave
