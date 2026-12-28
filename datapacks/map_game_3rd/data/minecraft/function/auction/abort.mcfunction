##
## 盲盒拍卖会：人数不足 2 人，取消开局并回到等候区
##
scoreboard players set auction.state state 0
execute as @a[tag=auction.play] run tellraw @s ["§c人数不足 2 人，盲盒拍卖会已取消。"]
function minecraft:auction/display/clean
# 清理档案 marker 与档案区块强制加载
execute in minecraft:overworld run kill @e[tag=auction.marker]
execute in minecraft:overworld run forceload remove -452 376 -452 376
execute as @a[team=auction,gamemode=!creative] run function minecraft:auction/join
tag @a remove auction.play
tag @a remove auction.in
tag @a remove auction.high
tag @a remove auction.turn
tag @a remove auction.ordered
tag @a remove auction.rank.new
tag @a remove auction.ranked
