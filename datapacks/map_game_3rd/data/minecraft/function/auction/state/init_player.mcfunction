##
## 盲盒拍卖会：写入玩家档案（宏，参数 idx 来自 storage minecraft:temp auction.idx）
##
$data modify storage auction:state players[$(idx)] set value {rank:0,wins:0,gold:0,u0:0,u1:0,u2:0,u3:0}
$execute store result storage auction:state players[$(idx)].u0 int 1 run data get entity @s UUID[0]
$execute store result storage auction:state players[$(idx)].u1 int 1 run data get entity @s UUID[1]
$execute store result storage auction:state players[$(idx)].u2 int 1 run data get entity @s UUID[2]
$execute store result storage auction:state players[$(idx)].u3 int 1 run data get entity @s UUID[3]
$execute store result storage auction:state players[$(idx)].gold int 1 run scoreboard players get @s auction.gold
$execute store result storage auction:state players[$(idx)].wins int 1 run scoreboard players get @s auction.wins
