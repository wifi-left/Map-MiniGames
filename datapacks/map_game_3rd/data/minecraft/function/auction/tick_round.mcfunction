##
## 盲盒拍卖会：当前轮每 tick 兜底
##
# 最高出价者离线：本轮重新起拍
execute if score auction.price board matches 1.. unless entity @a[tag=auction.high,tag=auction.in] run function minecraft:auction/flow/check
# 所有参与玩家都不在线：流拍
execute unless entity @a[tag=auction.in] run function minecraft:auction/flow/check
