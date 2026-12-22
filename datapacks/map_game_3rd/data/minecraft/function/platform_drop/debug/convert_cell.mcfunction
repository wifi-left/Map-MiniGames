##
## 掉落：调试直接把指定水格转化为玩家颜色羊毛并累计转化数
## 用法：/function platform_drop/debug/convert_cell {x:-367,y:-59,z:365,color:1}
##
$scoreboard players set platform_drop.dbg.color board $(color)
scoreboard players set platform_drop.dbg.ok board 0
$execute in minecraft:overworld if score platform_drop.dbg.color board matches 1..16 if block $(x) $(y) $(z) minecraft:water run scoreboard players set platform_drop.dbg.ok board 1
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 1 run setblock $(x) $(y) $(z) minecraft:white_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 2 run setblock $(x) $(y) $(z) minecraft:orange_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 3 run setblock $(x) $(y) $(z) minecraft:magenta_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 4 run setblock $(x) $(y) $(z) minecraft:light_blue_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 5 run setblock $(x) $(y) $(z) minecraft:yellow_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 6 run setblock $(x) $(y) $(z) minecraft:lime_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 7 run setblock $(x) $(y) $(z) minecraft:pink_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 8 run setblock $(x) $(y) $(z) minecraft:gray_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 9 run setblock $(x) $(y) $(z) minecraft:light_gray_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 10 run setblock $(x) $(y) $(z) minecraft:cyan_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 11 run setblock $(x) $(y) $(z) minecraft:purple_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 12 run setblock $(x) $(y) $(z) minecraft:blue_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 13 run setblock $(x) $(y) $(z) minecraft:brown_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 14 run setblock $(x) $(y) $(z) minecraft:green_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 15 run setblock $(x) $(y) $(z) minecraft:red_wool
$execute in minecraft:overworld if score platform_drop.dbg.ok board matches 1 if score platform_drop.dbg.color board matches 16 run setblock $(x) $(y) $(z) minecraft:black_wool
execute if score platform_drop.dbg.ok board matches 1 run scoreboard players add platform_drop.converted board 1
execute if score platform_drop.dbg.ok board matches 1 run tellraw @s ["§a[掉落调试] 指定水格已转化并累计。"]
execute unless score platform_drop.dbg.ok board matches 1 run tellraw @s ["§c[掉落调试] 指定位置不是水格或颜色无效，未转化。"]
