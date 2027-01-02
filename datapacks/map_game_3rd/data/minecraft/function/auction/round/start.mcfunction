##
## 盲盒拍卖会：开始新一轮（自由竞价，所有人随时可加价）
##
scoreboard players add auction.round board 1
execute if score auction.round board > auction.rounds board run return run function minecraft:auction/over/over
execute unless entity @a[team=auction] run return run function minecraft:auction/over/over

# 清空上一轮状态
tag @a[team=auction,tag=auction.high] remove auction.high
tag @a[team=auction,tag=auction.turn] remove auction.turn
function minecraft:auction/item/clear_team
scoreboard players set auction.price board 0
scoreboard players set auction.time board 10
scoreboard players set auction.phase_time board 0
scoreboard players set auction.revealed board 0

# 所有仍在场的玩家参与本轮
tag @a[team=auction] add auction.in
scoreboard players set auction.state state 3

# 生成本轮盲盒并展示
function minecraft:auction/round/generate
function minecraft:auction/display/init_round with storage auction:round
function minecraft:auction/host/round_show with storage auction:round
function minecraft:auction/display/dynamic
# 给所有可出价玩家发放举牌物品（金币不足者自动退出）
function minecraft:auction/turn/give
function minecraft:auction/hud
function minecraft:auction/flow/check
tag @a[team=auction] remove auction.ranked
tag @a[team=auction] remove auction.rank.new
