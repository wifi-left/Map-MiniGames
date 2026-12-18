##
## 盲盒拍卖会：结算阶段秒计时兜底
## end_stage=0：排名观看 3 秒；end_stage=1：结束语后 5 秒传送
##
execute unless score auction.state state matches 100 run return 0
scoreboard players remove auction.end_time board 1
execute if score auction.end_time board matches ..0 if score auction.end_stage board matches 0 run return run function minecraft:auction/over/closing
execute if score auction.end_time board matches ..0 if score auction.end_stage board matches 1 run return run function minecraft:auction/over/tp
