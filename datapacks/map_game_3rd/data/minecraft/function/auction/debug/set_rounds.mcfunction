##
## 盲盒拍卖会：调试——直接设置轮数
## 用法：/function minecraft:auction/debug/set_rounds {value:3}
##
$scoreboard players set auction.rounds board $(value)
tellraw @s ["§a[拍卖会调试] 轮数已设为 ",{"score":{"name":"auction.rounds","objective":"board"}}," 轮。"]
