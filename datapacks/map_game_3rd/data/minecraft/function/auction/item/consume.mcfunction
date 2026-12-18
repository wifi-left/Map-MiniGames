##
## 盲盒拍卖会：清除当前玩家的所有举牌物品并移除回合标签
##
function minecraft:auction/item/clear_self
tag @s remove auction.turn
