# 重置单个玩家的弹幕职业物品、属性、冷却与临时状态（保留 blaze.dm.uid）
clear @s *[custom_data~{blaze:"job"}]
scoreboard players set @s blaze.dm.job 0
scoreboard players set @s blaze.dm.auto 0
scoreboard players set @s blaze.dm.cd.ring 0
scoreboard players set @s blaze.dm.cd.spear 0
tag @s remove dm.owner.cur
# 移除该玩家已发射的弹幕与召唤的苦力怕
scoreboard players operation tmp.dm.owner board = @s blaze.dm.uid
execute in killerworld as @e[type=item_display,tag=dm.bullet] if score @s blaze.dm.owner = tmp.dm.owner board run kill @s
execute in killerworld as @e[type=creeper,tag=dm.creeper] if score @s blaze.dm.owner = tmp.dm.owner board run kill @s
tag @s remove dm.victim
tag @s remove dm.victim.cur
attribute @s minecraft:max_health base reset
attribute @s minecraft:armor base reset
attribute @s minecraft:movement_speed base reset
