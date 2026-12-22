# 未引信时向最近敌方玩家移动（前方无实心方块阻挡）
execute unless entity @s[tag=dm.fuse] if entity @s[tag=dm.team.a] facing entity @a[team=blaze.team.b,distance=..20,gamemode=adventure,limit=1,sort=nearest] feet positioned ^ ^ ^0.4 if block ~ ~ ~ #minecraft:replaceable positioned ^ ^ ^-0.25 run tp @s ~ ~ ~
execute unless entity @s[tag=dm.fuse] if entity @s[tag=dm.team.b] facing entity @a[team=blaze.team.a,distance=..20,gamemode=adventure,limit=1,sort=nearest] feet positioned ^ ^ ^0.4 if block ~ ~ ~ #minecraft:replaceable positioned ^ ^ ^-0.25 run tp @s ~ ~ ~
# 接近敌人后开始引信
execute if entity @s[tag=dm.team.a] if entity @a[team=blaze.team.b,distance=..2.5,gamemode=adventure] unless entity @s[tag=dm.fuse] run function minecraft:blaze/dm/creeper/start_fuse
execute if entity @s[tag=dm.team.b] if entity @a[team=blaze.team.a,distance=..2.5,gamemode=adventure] unless entity @s[tag=dm.fuse] run function minecraft:blaze/dm/creeper/start_fuse
execute if entity @s[tag=dm.fuse] run scoreboard players remove @s blaze.dm.fuse 1
execute if entity @s[tag=dm.fuse] if score @s blaze.dm.fuse matches ..0 run function minecraft:blaze/dm/creeper/explode
