##
## 盲盒拍卖会：调试——重置展示台与举牌物品
##
function minecraft:auction/display/clean
function minecraft:auction/item/clear_team
function minecraft:auction/display/create
execute if score auction.state state matches 2 run function minecraft:auction/display/prepare
execute if score auction.state state matches 3 if data storage auction:round cat run function minecraft:auction/display/init_round with storage auction:round
function minecraft:auction/display/dynamic
tellraw @s ["§a[拍卖会调试] 已重置展示台与举牌物品。"]
