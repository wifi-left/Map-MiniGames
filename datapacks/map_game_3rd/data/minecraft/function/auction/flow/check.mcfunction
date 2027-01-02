##
## 盲盒拍卖会：自由竞价兜底（仅依据仍在场 @a 参与者，不依赖离场/掉线玩家标签或计分）
## - 最高出价者已不在场则清空最高价并重新起拍
## - 其他玩家全部放弃/离场/无法出价且已有人出价：立即定音成交
## - 所有参与玩家都已不在场/放弃且无人出价：流拍
##
execute unless score auction.state state matches 3 run return 0

# 当前价为 0 时不应存在最高出价者
execute if score auction.price board matches 0 run tag @a[team=auction,tag=auction.high] remove auction.high
# 最高出价者已不在场（离场/掉线）：重新起拍
execute if score auction.price board matches 1.. unless entity @a[team=auction,tag=auction.high,tag=auction.in] run function minecraft:auction/flow/clear_high

scoreboard players set auction.active board 0
execute as @a[team=auction,tag=auction.in] run scoreboard players add auction.active board 1

# 只剩最高出价者：其他玩家已全部放弃/离场/无法出价，立即成交
execute if score auction.active board matches 1 if score auction.price board matches 1.. if entity @a[team=auction,tag=auction.high,tag=auction.in] run return run function minecraft:auction/flow/deal
# 所有参与玩家都不在场且无人出价：流拍
execute if score auction.active board matches 0 run return run function minecraft:auction/flow/void
