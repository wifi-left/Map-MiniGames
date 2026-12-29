##
## 洞洞墙：调试强制整场结算
## 用法：/function hole/debug/force_over
##
execute unless score hole.state state matches 2..3 run return run tellraw @s ["§c[洞洞墙调试] 仅准备阶段或对局进行中可强制结算。"]
tellraw @s ["§a[洞洞墙调试] 强制结算。"]
function minecraft:hole/over/over
