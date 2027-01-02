##
## 盲盒拍卖会：最高出价者已不在场（离场/掉线），本轮重新起拍并刷新所有仍在场可出价玩家的举牌物品
##
tag @a[team=auction,tag=auction.high] remove auction.high
scoreboard players set auction.price board 0
scoreboard players set auction.time board 10
function minecraft:auction/host/line {key:"leave_high",sound:"minecraft:entity.villager.ambient",pitch:0.9}
function minecraft:auction/turn/give
function minecraft:auction/display/dynamic
function minecraft:auction/hud
