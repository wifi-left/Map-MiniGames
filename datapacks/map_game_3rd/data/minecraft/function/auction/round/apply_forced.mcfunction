##
## 盲盒拍卖会：应用调试函数指定的盲盒参数（storage auction:state forced）
##
execute unless data storage auction:state forced run return 0
execute store result score auction.cat board run data get storage auction:state forced.cat
execute store result score auction.label board run data get storage auction:state forced.label
execute store result score auction.actual board run data get storage auction:state forced.actual
execute store result score auction.idx3 board run data get storage auction:state forced.idx
scoreboard players set auction.miswrap board 0
execute unless score auction.actual board = auction.label board run scoreboard players set auction.miswrap board 1
data remove storage auction:state forced
function minecraft:auction/round/select_from_scores
