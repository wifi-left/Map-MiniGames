# 自动弹幕按职业频率触发
execute unless score @s blaze.dm.job matches 1.. run return 0
scoreboard players add @s blaze.dm.auto 1
execute if score @s blaze.dm.job matches 1 if score @s blaze.dm.auto matches 12.. run function minecraft:blaze/dm/player/fire_scatter
execute if score @s blaze.dm.job matches 2 if score @s blaze.dm.auto matches 6.. run function minecraft:blaze/dm/player/fire_rapid
execute if score @s blaze.dm.job matches 3 if score @s blaze.dm.auto matches 16.. run function minecraft:blaze/dm/player/fire_sniper
