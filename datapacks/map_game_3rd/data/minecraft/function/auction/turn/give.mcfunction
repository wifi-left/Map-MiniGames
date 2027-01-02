##
## 盲盒拍卖会：自由竞价——刷新所有可出价玩家（非最高出价者）的举牌物品
##
execute unless score auction.state state matches 3 run return 0
function minecraft:auction/item/clear_team
execute as @a[team=auction,tag=auction.in,tag=!auction.high] run function minecraft:auction/turn/give_one
