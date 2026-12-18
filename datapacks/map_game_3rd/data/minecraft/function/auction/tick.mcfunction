##
## 盲盒拍卖会：每 tick 逻辑
##
execute unless score auction.state state matches 1..4 run return 0

# 场上没有任何可参与玩家时提前结束整场
execute if score auction.state state matches 2..4 unless entity @a[tag=auction.play] run return run function minecraft:auction/over/over

# 当前轮：掉线/离开兜底
execute if score auction.state state matches 3 run function minecraft:auction/tick_round
