##
## 盲盒拍卖会：金币不足 +10，自动退出本轮（执行者为玩家）
##
execute unless score auction.state state matches 3 run return 0
execute unless entity @s[tag=auction.in] run return 0
tag @s remove auction.in
tag @s remove auction.turn
function minecraft:auction/item/clear_self
tellraw @a[team=auction] [{"selector":"@s","color":"yellow"}," §7金币不足，无法继续出价，退出本轮。"]
execute in minecraft:overworld run playsound minecraft:entity.villager.no player @a[team=auction] -452 -59 389 1 0.8 1
