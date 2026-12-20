##
## 工坊大师：把执行者（玩家或带 slot 的档案 marker）对应工坊展示台复位为等待状态
##
execute unless score @s workshop.slot matches 0..15 run return 0
scoreboard players operation workshop.tmp.slot board = @s workshop.slot
execute store result storage workshop:tmp neutral_disp.slot int 1 run scoreboard players get workshop.tmp.slot board
function workshop/display/neutral with storage workshop:tmp neutral_disp
