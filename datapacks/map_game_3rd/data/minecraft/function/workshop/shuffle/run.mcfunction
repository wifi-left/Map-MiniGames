##
## 工坊大师：每场新开局从三档基础库各随机抽 cfg.sample_per_tier 张，合成后随机打乱（所有玩家共享本场序列）
##
data modify storage workshop:data orders set value []
data modify storage workshop:data pool set value []
# 简单档
data modify storage workshop:data tpool set from storage workshop:data base_orders.tier1
execute store result score workshop.shuffle.tierleft board run data get storage workshop:data base_orders.tier1
scoreboard players operation workshop.shuffle.take board = workshop.cfg.sample_per_tier board
function workshop/shuffle/take_tier
# 中等档
data modify storage workshop:data tpool set from storage workshop:data base_orders.tier2
execute store result score workshop.shuffle.tierleft board run data get storage workshop:data base_orders.tier2
scoreboard players operation workshop.shuffle.take board = workshop.cfg.sample_per_tier board
function workshop/shuffle/take_tier
# 困难档
data modify storage workshop:data tpool set from storage workshop:data base_orders.tier3
execute store result score workshop.shuffle.tierleft board run data get storage workshop:data base_orders.tier3
scoreboard players operation workshop.shuffle.take board = workshop.cfg.sample_per_tier board
function workshop/shuffle/take_tier
data remove storage workshop:data tpool
# 打乱抽取到的 30 张
execute store result score workshop.shuffle.left board run data get storage workshop:data pool
function workshop/shuffle/loop
data remove storage workshop:data pool
execute store result score workshop.order.count board run data get storage workshop:data orders
