# 标记执行者玩家对应的追踪 marker 仍在场（导出参数：tmp.blaze.owner）
# 执行者=在线玩家 @s
execute unless score @s blaze.dm.uid matches 1.. run return 0
scoreboard players operation tmp.blaze.owner board = @s blaze.dm.uid
execute in killerworld as @e[type=marker,tag=blaze.owner.track] if score @s blaze.dm.owner = tmp.blaze.owner board run tag @s add blaze.owner.online
