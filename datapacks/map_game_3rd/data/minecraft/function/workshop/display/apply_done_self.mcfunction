##
## 工坊大师：把执行者对应工坊展示台设为“全部订单完成”
##
execute unless score @s workshop.slot matches 0..15 run return 0
scoreboard players operation workshop.tmp.slot board = @s workshop.slot
execute store result storage workshop:tmp done_disp.slot int 1 run scoreboard players get workshop.tmp.slot board
function workshop/display/apply_done with storage workshop:tmp done_disp
