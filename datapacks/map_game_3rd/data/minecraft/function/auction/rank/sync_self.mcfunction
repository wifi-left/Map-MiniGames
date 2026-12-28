##
## 盲盒拍卖会：按执行者 auction.idx 从档案 marker 读回名次/金币/拍得件数（执行者为在线参与者）
##
data modify storage minecraft:temp auction_idx set value {idx:0}
execute store result storage minecraft:temp auction_idx.idx int 1 run scoreboard players get @s auction.idx
function minecraft:auction/rank/read_self with storage minecraft:temp auction_idx
