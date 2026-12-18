##
## 盲盒拍卖会：调试——强制本轮流拍
##
execute unless score auction.state state matches 3 run return run tellraw @s ["§c当前不在竞价阶段。"]
function minecraft:auction/flow/void
tellraw @s ["§a[拍卖会调试] 已强制本轮流拍。"]
