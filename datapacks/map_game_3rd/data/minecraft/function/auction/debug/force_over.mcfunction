##
## 盲盒拍卖会：调试——强制整场结算
##
execute if score auction.state state matches 100 run return run tellraw @s ["§e已经处于结算阶段。"]
function minecraft:auction/over/over
tellraw @s ["§a[拍卖会调试] 已强制结算。"]
