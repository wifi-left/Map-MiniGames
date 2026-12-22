execute if score @s blaze.dm.job matches 1 run function minecraft:blaze/dm/fire/scatter
execute if score @s blaze.dm.job matches 2 run function minecraft:blaze/dm/fire/rapid
execute if score @s blaze.dm.job matches 3 run function minecraft:blaze/dm/fire/sniper
execute unless score @s blaze.dm.job matches 1.. run tellraw @s ["§c请先设置弹幕职业。"]
execute if score @s blaze.dm.job matches 1.. run tellraw @s ["§a[弹幕调试] 已触发一次当前职业自动弹幕。"]
