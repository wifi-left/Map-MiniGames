##
## 工坊大师：调试——强制完成执行者当前订单（仅波次进行中且执行者为上场玩家）
##
execute unless score workshop.state state matches 3 run return run tellraw @s ["§c[工坊大师调试] 仅波次进行中（state=3）可强制完成。"]
execute unless entity @s[team=workshop,scores={workshop.slot=0..15}] run return run tellraw @s ["§c[工坊大师调试] 只有当前波次上场玩家可以强制完成（请以该玩家身份执行）。"]
execute unless score @s workshop.slot matches 0..15 run return run tellraw @s ["§c[工坊大师调试] 当前玩家没有有效工坊。"]
execute if score @s workshop.done >= workshop.order.count board run return run tellraw @s ["§c[工坊大师调试] 已完成全部订单。"]
execute if score workshop.cfg.bingo board matches 1 run return run function workshop/bingo/force_next
function workshop/order/complete
tellraw @s ["§a[工坊大师调试] 已强制完成当前订单。"]
