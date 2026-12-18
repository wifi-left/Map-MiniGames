##
## 盲盒拍卖会：错误包装——与标签相邻 1 档（边界档只取唯一相邻方向）
##
scoreboard players set auction.miswrap board 1
execute if score auction.label board matches 0 run scoreboard players set auction.actual board 1
execute if score auction.label board matches 4 run scoreboard players set auction.actual board 3
execute if score auction.label board matches 1..3 run function minecraft:auction/round/adjacent_coin
