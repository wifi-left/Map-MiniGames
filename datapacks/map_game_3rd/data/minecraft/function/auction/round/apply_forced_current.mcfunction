##
## 盲盒拍卖会：调试用——把强制参数立即应用到当前轮
##
execute unless score auction.state state matches 3 run return 0
scoreboard players set auction.price board 0
scoreboard players set auction.time board 10
tag @a[team=auction,tag=auction.high] remove auction.high
function minecraft:auction/round/apply_forced
function minecraft:auction/display/init_round with storage auction:round
function minecraft:auction/display/dynamic
function minecraft:auction/turn/give
function minecraft:auction/flow/check
