##
## 工坊大师：调试——强制所有当前波次上场玩家完成各自当前订单
##
execute unless score workshop.state state matches 3 run return run tellraw @a ["§c[工坊大师调试] 仅波次进行中（state=3）可强制完成。"]
execute if score workshop.cfg.bingo board matches 1 run tellraw @a ["§e[工坊大师调试] 已为全部上场队伍各点亮一个 Bingo 格。"]
execute if score workshop.cfg.bingo board matches 1 run return run function workshop/bingo/force_all
tellraw @a ["§e[工坊大师调试] 强制完成全部上场玩家的当前订单。"]
execute as @a[team=workshop,scores={workshop.slot=0..15}] if score @s workshop.done < workshop.order.count board run function workshop/order/complete
