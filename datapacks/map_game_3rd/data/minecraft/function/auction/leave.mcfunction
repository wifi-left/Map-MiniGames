##
## 盲盒拍卖会：玩家中途离场（/trigger hub 等，由 player:cleartags 调用）
## 保留其金币到玩家档案，退出当前轮；已离线/离场者仍参与最终排名。
##
execute unless score auction.state state matches 2..99 run return 0
execute unless entity @s[tag=auction.play] run return 0

# 先归档当前金币，再退出本轮
function minecraft:auction/state/entry_snapshot
execute if score auction.state state matches 3 run tag @s remove auction.in
execute if score auction.state state matches 3 run function minecraft:auction/leave_round

tag @s remove auction.play
tag @s remove auction.in
tag @s remove auction.turn
tag @s remove auction.high
function minecraft:auction/item/clear_self

# 重新检查本轮是否应流拍/重新起拍
execute if score auction.state state matches 3 run function minecraft:auction/flow/check
