# 起床战争：出生点 / 商店附近的放置保护，每秒执行一次（由 second_game 调用）
# 只枚举固定偏移（不用宏）；命中 #minecraft:bedblocks 就掉落成物品并清空
execute as @e[tag=bw.spawn,type=marker] at @s run function minecraft:bedwars/protect/spawn
execute as @e[tag=shop,type=text_display] at @s run function minecraft:bedwars/protect/shop
execute as @e[tag=shop2,type=text_display] at @s run function minecraft:bedwars/protect/shop
execute as @e[tag=dmshop,type=text_display] at @s run function minecraft:bedwars/protect/shop
