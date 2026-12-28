##
## 盲盒拍卖会：写入玩家档案金币/拍得件数（宏，参数 idx 来自 storage minecraft:temp auction.idx）
## 同时同步到同 idx 的档案 marker，供离场/掉线后仍参与最终排名
##
$execute store result storage auction:state players[$(idx)].gold int 1 run scoreboard players get @s auction.gold
$execute store result storage auction:state players[$(idx)].wins int 1 run scoreboard players get @s auction.wins
$execute in minecraft:overworld run scoreboard players operation @e[tag=auction.marker,scores={auction.idx=$(idx)},limit=1] auction.gold = @s auction.gold
$execute in minecraft:overworld run scoreboard players operation @e[tag=auction.marker,scores={auction.idx=$(idx)},limit=1] auction.wins = @s auction.wins
