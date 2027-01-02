##
## 盲盒拍卖会：10 秒无人加价，定音
##
execute unless score auction.state state matches 3 run return 0
# 最高出价者已离线：先按重新起拍处理，不直接流拍
execute if score auction.price board matches 1.. unless entity @a[team=auction,tag=auction.high,tag=auction.in] run return run function minecraft:auction/flow/check
execute if score auction.price board matches 1.. if entity @a[team=auction,tag=auction.high,tag=auction.in] run return run function minecraft:auction/flow/deal
return run function minecraft:auction/flow/void
