##
## 盲盒拍卖会：刷新玩家当前金币/拍得件数到档案存储与 marker（执行者为玩家）
##
data modify storage minecraft:temp auction_idx set value {idx:0}
execute store result storage minecraft:temp auction_idx.idx int 1 run scoreboard players get @s auction.idx
function minecraft:auction/state/snapshot with storage minecraft:temp auction_idx
