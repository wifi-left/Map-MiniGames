##
## 盲盒拍卖会：为玩家建立排名档案（执行者为玩家）
##
data modify storage minecraft:temp auction_idx set value {idx:0}
execute store result storage minecraft:temp auction_idx.idx int 1 run scoreboard players get @s auction.idx
function minecraft:auction/state/init_player with storage minecraft:temp auction_idx
