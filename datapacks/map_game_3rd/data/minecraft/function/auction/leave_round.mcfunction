##
## 盲盒拍卖会：离场玩家本轮处理（执行者为正在离开的玩家）
##
scoreboard players set auction.left_high board 0
execute if entity @s[tag=auction.high] run scoreboard players set auction.left_high board 1
execute if score auction.left_high board matches 1 run tag @a[tag=auction.high] remove auction.high
execute if score auction.left_high board matches 1 run scoreboard players set auction.price board 0
execute if score auction.left_high board matches 1 run scoreboard players set auction.time board 10
execute if score auction.left_high board matches 1 run function minecraft:auction/host/line {key:"leave_high",sound:"minecraft:entity.villager.ambient",pitch:0.9}
execute if score auction.left_high board matches 1 run function minecraft:auction/turn/give
execute if score auction.left_high board matches 1 run function minecraft:auction/display/dynamic
execute if score auction.left_high board matches 1 run function minecraft:auction/hud
