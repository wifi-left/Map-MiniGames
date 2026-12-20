##
## 工坊大师：读取执行者当前订单到 storage workshop:tmp cur（含 next）
## 仅在 workshop.done <= 订单数-1 时有效
##
execute if score @s workshop.done >= workshop.order.count board run return 0
scoreboard players operation workshop.tmp.idx board = @s workshop.done
execute store result storage workshop:tmp pick.i int 1 run scoreboard players get workshop.tmp.idx board
scoreboard players add workshop.tmp.idx board 1
execute store result storage workshop:tmp pick.j int 1 run scoreboard players get workshop.tmp.idx board
function workshop/order/get with storage workshop:tmp pick
