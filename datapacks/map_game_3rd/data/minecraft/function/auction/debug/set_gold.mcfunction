##
## 盲盒拍卖会：调试——直接设置初始金币（同时刷新本场玩家金币）
## 用法：/function minecraft:auction/debug/set_gold {value:100}
##
$scoreboard players set auction.default_gold board $(value)
$execute as @a[tag=auction.play] run scoreboard players set @s auction.gold $(value)
$execute in minecraft:overworld run scoreboard players set @e[tag=auction.marker] auction.gold $(value)
execute as @a[tag=auction.play] run function minecraft:auction/state/entry_snapshot
function minecraft:auction/hud
execute if score auction.state state matches 3 run function minecraft:auction/display/dynamic
tellraw @s ["§a[拍卖会调试] 初始金币已设为 ",{"score":{"name":"auction.default_gold","objective":"board"}}," 金币。"]
