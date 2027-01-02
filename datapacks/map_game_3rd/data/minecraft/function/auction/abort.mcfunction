##
## 盲盒拍卖会：人数不足 2 人，取消开局并回到等候区
##
scoreboard players set auction.state state 0
execute as @a[team=auction] run tellraw @s ["§c人数不足 2 人，盲盒拍卖会已取消。"]
function minecraft:auction/display/clean
# 清理档案 marker 与档案区块强制加载
execute in minecraft:overworld run kill @e[tag=auction.marker]
execute in minecraft:overworld run forceload remove -452 376 -452 376
execute as @a[team=auction,gamemode=!creative] run function minecraft:auction/join
tag @a[team=auction] remove auction.in
tag @a[team=auction] remove auction.high
tag @a[team=auction] remove auction.turn
tag @a[team=auction] remove auction.ordered
tag @a[team=auction] remove auction.rank.new
tag @a[team=auction] remove auction.ranked
