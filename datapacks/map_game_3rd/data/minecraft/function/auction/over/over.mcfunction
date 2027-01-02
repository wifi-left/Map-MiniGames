##
## 盲盒拍卖会：整场结算与排名展示（先展示排名 3 秒，再由拍卖师说结束语）
##
execute if score auction.state state matches 100 run return 0
scoreboard players set auction.state state 100
schedule clear minecraft:auction/host/reveal_late
schedule clear minecraft:auction/host/open_late
schedule clear minecraft:auction/over/closing
schedule clear minecraft:auction/over/tp

# 清理本轮竞价状态
tag @a[team=auction] remove auction.in
tag @a[team=auction] remove auction.turn
tag @a[team=auction] remove auction.high
function minecraft:auction/item/clear_team
scoreboard players set auction.price board 0

# 刷新所有在线参与者档案（含中途离开/掉线者此前已写入的存储与 marker）
execute as @a[team=auction] run function minecraft:auction/state/entry_snapshot

# 展示与排名
function minecraft:auction/display/over
function minecraft:auction/display/dynamic
function minecraft:auction/rank/calc

# 小游戏派对积分：按最终名次发放（前 5 名依次 5/4/3/2/1，并列同名次）
execute as @a[team=auction,tag=play.total,scores={auction.rank=1}] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=auction,tag=play.total,scores={auction.rank=2}] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=auction,tag=play.total,scores={auction.rank=3}] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=auction,tag=play.total,scores={auction.rank=4}] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=auction,tag=play.total,scores={auction.rank=5}] run function minecraft:small_games/total/win_score {score:1}

# 先给 3 秒观看排名，再进入拍卖师结束语
execute as @a[team=auction,gamemode=adventure] run gamemode spectator @s
scoreboard players set auction.end_stage board 0
scoreboard players set auction.end_time board 3
schedule function minecraft:auction/over/closing 3s replace
