##
## 工坊大师：Bingo 按当前优先级 tier（3→2→1）扫描 25 格寻找可交付格（玩家执行）
##
execute if score workshop.bingo.found board matches 1 run return 0
scoreboard players set workshop.bingo.i board 0
function workshop/bingo/scan_loop
scoreboard players remove workshop.bingo.tier board 1
execute if score workshop.bingo.found board matches 1 run return 0
execute if score workshop.bingo.tier board matches 1.. run function workshop/bingo/scan_tier
