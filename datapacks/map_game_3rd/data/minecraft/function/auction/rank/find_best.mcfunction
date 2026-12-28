##
## 盲盒拍卖会：用当前档案 marker 金币更新最高金币（由 rank/step 逐个档案调用，保证顺序比较）
##
execute if score @s auction.gold > auction.rank.best board run scoreboard players operation auction.rank.best board = @s auction.gold
