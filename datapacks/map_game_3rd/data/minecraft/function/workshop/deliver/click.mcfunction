##
## 工坊大师：交付台右键处理（执行者为点击玩家）
##
execute unless score workshop.state state matches 3 run return 0
execute unless entity @s[team=workshop,scores={workshop.slot=0..15}] run return 0
execute unless score @s workshop.slot matches 0..15 run return 0
execute if score @s workshop.cd matches 1.. run return 0
execute if score workshop.cfg.bingo board matches 1 run return run function workshop/bingo/click
execute if score @s workshop.done >= workshop.order.count board run return run function workshop/deliver/done_all

function workshop/order/load_self
scoreboard players set workshop.deliver.ok board 0
function workshop/order/match with storage workshop:tmp cur
execute if score workshop.deliver.ok board matches 0 run return run function workshop/deliver/reject with storage workshop:tmp cur
function workshop/order/complete
