##
## 盲盒拍卖会：揭晓停留结束，进入下一轮或整场结算
##
tag @a[team=auction,tag=auction.high] remove auction.high
function minecraft:auction/item/clear_team
execute if score auction.round board >= auction.rounds board run return run function minecraft:auction/over/over
function minecraft:auction/round/start
