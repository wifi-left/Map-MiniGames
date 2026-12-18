##
## 盲盒拍卖会：逐个给未排序参与者分配唯一 auction.idx（0..pcount-1）
##
execute unless entity @a[tag=auction.play,tag=!auction.ordered] run return 0
execute as @a[tag=auction.play,tag=!auction.ordered,limit=1] run function minecraft:auction/order/assign_one
