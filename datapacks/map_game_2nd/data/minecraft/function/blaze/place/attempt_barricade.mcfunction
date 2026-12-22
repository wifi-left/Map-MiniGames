# 从视线方向前 1~4 格寻找空气且下方为可支撑实心方块的位置放置路障
tag @s remove blaze.place.ok
execute anchored eyes positioned ^ ^ ^1 align xyz if block ~ ~ ~ air unless block ~ ~-1 ~ #minecraft:replaceable unless block ~ ~-1 ~ #blaze:no_support unless entity @s[tag=blaze.place.ok] run function minecraft:blaze/place/barricade_confirm
execute anchored eyes positioned ^ ^ ^2 align xyz if block ~ ~ ~ air unless block ~ ~-1 ~ #minecraft:replaceable unless block ~ ~-1 ~ #blaze:no_support unless entity @s[tag=blaze.place.ok] run function minecraft:blaze/place/barricade_confirm
execute anchored eyes positioned ^ ^ ^3 align xyz if block ~ ~ ~ air unless block ~ ~-1 ~ #minecraft:replaceable unless block ~ ~-1 ~ #blaze:no_support unless entity @s[tag=blaze.place.ok] run function minecraft:blaze/place/barricade_confirm
execute anchored eyes positioned ^ ^ ^4 align xyz if block ~ ~ ~ air unless block ~ ~-1 ~ #minecraft:replaceable unless block ~ ~-1 ~ #blaze:no_support unless entity @s[tag=blaze.place.ok] run function minecraft:blaze/place/barricade_confirm
