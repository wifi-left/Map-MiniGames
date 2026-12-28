##
## 赛车：调试给玩家发放指定道具（1冲刺 2护盾 3陷阱 4追踪 5烟雾）
## 用法：/execute as <玩家> run function car_race/debug/give_item {item:1}
##
$scoreboard players set car.tmp.item temp $(item)
execute unless score car.tmp.item temp matches 1..5 run return run tellraw @s ["§c[赛车调试] 道具编号须为 1..5。"]
function minecraft:car_race/item/give_selected
$tellraw @s ["§a[赛车调试] 已发放道具编号 $(item)。"]
