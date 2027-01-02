##
## 盲盒拍卖会：清理上一场残留并初始化本场
##
schedule clear minecraft:auction/host/open_late
schedule clear minecraft:auction/host/reveal_late
schedule clear minecraft:auction/host/settle_late

# 清理展示实体与掉落物/举牌物品
function minecraft:auction/display/clean
function minecraft:auction/item/kill_drops
function minecraft:auction/item/clear_team
# 清理上一场档案 marker 与档案区块强制加载
execute in minecraft:overworld run kill @e[tag=auction.marker]
execute in minecraft:overworld run forceload remove -452 376 -452 376

# 清理玩家本模块临时标签
tag @a[team=auction] remove auction.in
tag @a[team=auction] remove auction.high
tag @a[team=auction] remove auction.turn
tag @a[team=auction] remove auction.ordered
tag @a[team=auction] remove auction.rank.new
tag @a[team=auction] remove auction.ranked
execute as @a[team=auction] run scoreboard players reset @s auction.rnd

# 清理共享数据与临时存储
data remove storage auction:state forced
data remove storage auction:round cat
data remove storage auction:round miswrap
data modify storage auction:state players set value []
data modify storage auction:state ranking_msg set value []

scoreboard players set auction.round board 0
scoreboard players set auction.price board 0
scoreboard players set auction.time board 0
scoreboard players set auction.phase_time board 0
scoreboard players set auction.curidx board 0
scoreboard players set auction.pcount board 0
scoreboard players set auction.active board 0
scoreboard players set auction.nextidx board 0
scoreboard players set auction.findcount board 0
scoreboard players set auction.need board 0
scoreboard players set auction.tmp board 0
scoreboard players set auction.deal_value board 0
scoreboard players set auction.startidx board 0
scoreboard players set auction.left_high board 0
scoreboard players set auction.end_time board 0
scoreboard players set auction.revealed board 0
scoreboard players set auction.end_stage board 0

function minecraft:auction/resetover
