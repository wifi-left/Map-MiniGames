##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 

# 性能：resetshop 既由 second 每秒调用，也会被每名玩家的购买各调用一次；
# 整店补货是全量重写，同一 tick 内重复执行没有意义，用 gametime 去重
execute store result score bw.shop.tick board run time query gametime
execute if score bw.shop.last board = bw.shop.tick board run return 0
scoreboard players operation bw.shop.last board = bw.shop.tick board

# 商店防误放：玩家可能趁槽位被拿空时把自己的物品塞进商店容器，
# 下面补货用的 item replace 会把它直接覆盖消失；这里先把非商店物品掉到地上
execute as @e[tag=dmshop] at @s run function minecraft:bedwars/shop/drop_foreign
execute as @e[tag=shop] at @s run function minecraft:bedwars/shop/drop_foreign
execute as @e[tag=shop2] at @s run function minecraft:bedwars/shop/drop_foreign

# execute as @e[tag=dmshop] at @s run data modify block ~ ~-1 ~ Items set from storage minecraft:dmshop Item
execute as @e[tag=dmshop] at @s run function minecraft:bedwars/reset_shop/dmshop
execute unless score bw.mode state matches 3 as @e[tag=shop] at @s run function minecraft:bedwars/reset_shop/shop1
execute unless score bw.mode state matches 3 as @e[tag=shop2] at @s run function minecraft:bedwars/reset_shop/shop2

execute if score bw.mode state matches 3 run function minecraft:bedwars/special/xp_shop