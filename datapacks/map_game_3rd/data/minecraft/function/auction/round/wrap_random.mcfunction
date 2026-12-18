##
## 盲盒拍卖会：错误包装——其他 4 档中均匀随机
##
scoreboard players set auction.miswrap board 1
execute store result score auction.coin board run random value 0..3
# 标签 0 → 1/2/3/4
execute if score auction.label board matches 0 run scoreboard players operation auction.actual board = auction.coin board
execute if score auction.label board matches 0 run scoreboard players add auction.actual board 1
# 标签 1 → 0/2/3/4
execute if score auction.label board matches 1 if score auction.coin board matches 0 run scoreboard players set auction.actual board 0
execute if score auction.label board matches 1 if score auction.coin board matches 1 run scoreboard players set auction.actual board 2
execute if score auction.label board matches 1 if score auction.coin board matches 2 run scoreboard players set auction.actual board 3
execute if score auction.label board matches 1 if score auction.coin board matches 3 run scoreboard players set auction.actual board 4
# 标签 2 → 0/1/3/4
execute if score auction.label board matches 2 if score auction.coin board matches 0 run scoreboard players set auction.actual board 0
execute if score auction.label board matches 2 if score auction.coin board matches 1 run scoreboard players set auction.actual board 1
execute if score auction.label board matches 2 if score auction.coin board matches 2 run scoreboard players set auction.actual board 3
execute if score auction.label board matches 2 if score auction.coin board matches 3 run scoreboard players set auction.actual board 4
# 标签 3 → 0/1/2/4
execute if score auction.label board matches 3 if score auction.coin board matches 0 run scoreboard players set auction.actual board 0
execute if score auction.label board matches 3 if score auction.coin board matches 1 run scoreboard players set auction.actual board 1
execute if score auction.label board matches 3 if score auction.coin board matches 2 run scoreboard players set auction.actual board 2
execute if score auction.label board matches 3 if score auction.coin board matches 3 run scoreboard players set auction.actual board 4
# 标签 4 → 0/1/2/3
execute if score auction.label board matches 4 run scoreboard players operation auction.actual board = auction.coin board
