##
## 盲盒拍卖会：调试——强制本轮成交
##
execute unless score auction.state state matches 3 run return run tellraw @s ["§c当前不在竞价阶段。"]
execute unless entity @a[team=auction,tag=auction.high,tag=auction.in] run function minecraft:auction/debug/force_pick_winner
execute unless entity @a[team=auction,tag=auction.high,tag=auction.in] run return run tellraw @s ["§c场上没有可成交的参与者。"]
function minecraft:auction/flow/deal
tellraw @s ["§a[拍卖会调试] 已强制本轮成交。"]
