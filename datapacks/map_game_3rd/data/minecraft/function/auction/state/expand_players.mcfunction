##
## 盲盒拍卖会：把玩家档案列表预先扩展到本场人数（避免按下标写入越界）
##
execute if score auction.alloc board >= auction.pcount board run return 0
data modify storage auction:state players append value {rank:0,wins:0,gold:0,u0:0,u1:0,u2:0,u3:0}
scoreboard players add auction.alloc board 1
return run function minecraft:auction/state/expand_players
