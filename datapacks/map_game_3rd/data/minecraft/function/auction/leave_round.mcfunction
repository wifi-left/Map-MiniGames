##
## 盲盒拍卖会：离场后的本轮处理（兼容/手动入口；常规离场由 tick_round 每 tick 调 flow/check）
## 不再读取离场玩家标签或计分，直接由 flow/check 依据仍在场参与者重新判定
##
execute unless score auction.state state matches 3 run return 0
function minecraft:auction/flow/check
