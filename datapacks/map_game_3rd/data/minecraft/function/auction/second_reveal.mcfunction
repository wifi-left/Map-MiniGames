##
## 盲盒拍卖会：成交/流拍停留计时
## revealed=0：成交后等待约 2 秒开箱；revealed=1：开箱/流拍后等待约 2 秒进入下一轮
##
scoreboard players remove auction.phase_time board 1
execute if score auction.phase_time board matches ..0 if score auction.revealed board matches 0 run return run function minecraft:auction/round/open_box
execute if score auction.phase_time board matches ..0 if score auction.revealed board matches 1 run return run function minecraft:auction/round/reveal_next
function minecraft:auction/display/dynamic
