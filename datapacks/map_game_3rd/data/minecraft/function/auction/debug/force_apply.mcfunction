##
## 盲盒拍卖会：调试——应用当前轮强制参数
##
execute unless score auction.state state matches 3 run return 0
function minecraft:auction/round/apply_forced_current
tellraw @s ["§a[拍卖会调试] 已应用指定的当前轮盲盒。"]
