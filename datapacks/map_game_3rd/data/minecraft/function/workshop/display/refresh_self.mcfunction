##
## 工坊大师：按执行者玩家进度刷新其工坊展示台（执行者为玩家）
##
execute unless score @s workshop.slot matches 0..15 run return 0
execute if score workshop.cfg.bingo board matches 1 run return run function workshop/bingo/refresh_disp
execute if score @s workshop.done >= workshop.order.count board run return run function workshop/display/apply_done_self
function workshop/order/load_self
scoreboard players operation workshop.tmp.slot board = @s workshop.slot
execute store result storage workshop:tmp cur.slot int 1 run scoreboard players get workshop.tmp.slot board
function workshop/display/apply with storage workshop:tmp cur
