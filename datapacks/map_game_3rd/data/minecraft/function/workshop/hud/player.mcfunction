##
## 工坊大师：波次进行中单名上场玩家的 Actionbar（执行者为玩家）
##
execute if score workshop.cfg.bingo board matches 1 run return run function workshop/hud/bingo_player
execute if score @s workshop.done >= workshop.order.count board run return run title @s actionbar [{"text":"第 ","color":"gray"},{"score":{"name":"workshop.wave","objective":"board"},"color":"gold"},{"text":" 波 | 剩余 ","color":"gray"},{"score":{"name":"workshop.hud.sec","objective":"board"},"color":"red"},{"text":"s | 积分 ","color":"gray"},{"score":{"name":"@s","objective":"workshop.score"},"color":"gold"},{"text":" | 完成 ","color":"gray"},{"score":{"name":"@s","objective":"workshop.done"},"color":"green"},{"text":"/","color":"gray"},{"score":{"name":"workshop.order.count","objective":"board"},"color":"green"},{"text":" | 全部订单已完成","color":"yellow"}]
function workshop/order/load_self
function workshop/hud/show with storage workshop:tmp cur
