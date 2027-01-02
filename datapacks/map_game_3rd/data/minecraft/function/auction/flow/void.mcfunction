##
## 盲盒拍卖会：本轮流拍（无人出价且最后一人也放弃）
##
scoreboard players set auction.state state 4
scoreboard players set auction.phase_time board 2
scoreboard players set auction.revealed board 1
tag @a[team=auction,tag=auction.turn] remove auction.turn
tag @a[team=auction,tag=auction.high] remove auction.high
function minecraft:auction/item/clear_team
function minecraft:auction/display/reveal_void
function minecraft:auction/display/dynamic
function minecraft:auction/host/void
function minecraft:auction/hud
