##
## 盲盒拍卖会：调试——没有最高出价者时选一名参与玩家作为赢家
##
execute as @a[tag=auction.in,tag=!auction.high,limit=1] run tag @s add auction.high
execute if entity @a[tag=auction.high,tag=auction.in] if score auction.price board matches ..0 run scoreboard players set auction.price board 10
