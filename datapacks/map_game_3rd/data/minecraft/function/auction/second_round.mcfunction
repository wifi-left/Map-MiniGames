##
## 盲盒拍卖会：每次加价后 10 秒无人加价即定音
##
scoreboard players remove auction.time board 1
execute if score auction.time board matches ..0 run return run function minecraft:auction/round/time_up
function minecraft:auction/display/dynamic
