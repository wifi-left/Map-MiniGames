##
## 工坊大师：清理执行者（玩家或带 slot 的档案 marker）对应 slot 的工坊
##
execute unless score @s workshop.slot matches 0..15 run return 0
scoreboard players operation workshop.tmp.slot board = @s workshop.slot
execute store result storage workshop:tmp slot.slot int 1 run scoreboard players get workshop.tmp.slot board
function workshop/station/clear_by_slot with storage workshop:tmp slot
