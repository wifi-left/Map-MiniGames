##
## 盲盒拍卖会：给当前选中的参与者分配下一个 auction.idx，并继续分配
##
scoreboard players operation @s auction.idx = auction.nextidx board
tag @s add auction.ordered
scoreboard players add auction.nextidx board 1
function minecraft:auction/order/assign
