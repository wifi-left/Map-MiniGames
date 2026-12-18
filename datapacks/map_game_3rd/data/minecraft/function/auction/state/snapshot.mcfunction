##
## 盲盒拍卖会：写入玩家档案金币/拍得件数（宏，参数 idx 来自 storage minecraft:temp auction.idx）
##
$execute store result storage auction:state players[$(idx)].gold int 1 run scoreboard players get @s auction.gold
$execute store result storage auction:state players[$(idx)].wins int 1 run scoreboard players get @s auction.wins
