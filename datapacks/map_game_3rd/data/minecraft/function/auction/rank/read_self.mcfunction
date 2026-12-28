##
## 盲盒拍卖会：从档案 marker 读回执行者玩家的名次/金币/拍得件数（宏，参数 idx 来自 storage minecraft:temp auction_idx）
##
$execute in minecraft:overworld run scoreboard players operation @s auction.rank = @e[tag=auction.marker,scores={auction.idx=$(idx)},limit=1] auction.rank
$execute in minecraft:overworld run scoreboard players operation @s auction.gold = @e[tag=auction.marker,scores={auction.idx=$(idx)},limit=1] auction.gold
$execute in minecraft:overworld run scoreboard players operation @s auction.wins = @e[tag=auction.marker,scores={auction.idx=$(idx)},limit=1] auction.wins
