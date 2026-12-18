##
## 盲盒拍卖会：准备倒计时（5 秒）
##
scoreboard players remove auction.time board 1
execute if score auction.time board matches ..0 run return run function minecraft:auction/round/start
function minecraft:auction/display/dynamic
