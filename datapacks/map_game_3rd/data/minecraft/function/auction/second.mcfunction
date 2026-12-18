##
## 盲盒拍卖会：每秒逻辑（由 map_main/second 调用）
##
execute if score auction.state state matches 3 run function minecraft:auction/second_round
execute if score auction.state state matches 4 run function minecraft:auction/second_reveal
execute if score auction.state state matches 2 run function minecraft:auction/second_prepare
execute if score auction.state state matches 100 run function minecraft:auction/second_over

# 非战斗安全与 HUD
effect give @a[team=auction] minecraft:resistance 2 125 true
function minecraft:auction/hud
