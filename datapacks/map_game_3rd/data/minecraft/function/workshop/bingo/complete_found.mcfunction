##
## 工坊大师：Bingo 匹配成功——消耗物品并点亮对应格子（玩家执行，bfound 为匹配订单）
##
scoreboard players set @s workshop.cd 5
function workshop/bingo/consume_cell with storage workshop:tmp bfound
function workshop/bingo/apply_mark
