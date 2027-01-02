##
## 盲盒拍卖会：当前轮每 tick 兜底
## 仅依据仍在场且在 auction 队伍的 @a[team=auction,tag=auction.in] 统计：最高出价者或其他参与者离场/掉线后，
## 由 flow/check 统一处理重新起拍、只剩最高出价者成交或无人留在场流拍；
## 不依赖离场玩家标签或 auction.gold/idx 计分仍在。
##
execute unless score auction.state state matches 3 run return 0
function minecraft:auction/flow/check
