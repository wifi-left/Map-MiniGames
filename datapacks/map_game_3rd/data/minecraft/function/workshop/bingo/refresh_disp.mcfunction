##
## 工坊大师：Bingo 模式下刷新执行者所在槽位的展示台（展示 Bingo 进度与查看提示，图标为指南针）
##
execute unless score @s workshop.slot matches 0..15 run return 0
scoreboard players operation workshop.sync.idx board = @s workshop.idx
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.sync.idx board run function workshop/bingo/read_info_marker

scoreboard players operation workshop.bingo.lt.board board = workshop.sync.time board
scoreboard players set workshop.tmp.2 temp 2
scoreboard players operation workshop.bingo.lt.board board /= workshop.tmp.2 temp
scoreboard players set workshop.tmp.10 temp 10
scoreboard players operation workshop.bingo.lsec board = workshop.bingo.lt.board board
scoreboard players operation workshop.bingo.lsec board /= workshop.tmp.10 temp
scoreboard players operation workshop.bingo.ltenth board = workshop.bingo.lt.board board
scoreboard players operation workshop.bingo.ltenth board %= workshop.tmp.10 temp

execute store result storage workshop:tmp bdisp.slot int 1 run scoreboard players get @s workshop.slot
execute store result storage workshop:tmp bdisp.done int 1 run scoreboard players get @s workshop.done
execute store result storage workshop:tmp bdisp.lines int 1 run scoreboard players get workshop.bingo.lines board
execute store result storage workshop:tmp bdisp.lsec int 1 run scoreboard players get workshop.bingo.lsec board
execute store result storage workshop:tmp bdisp.ltenth int 1 run scoreboard players get workshop.bingo.ltenth board

function workshop/bingo/disp_icon with storage workshop:tmp bdisp
execute if score workshop.bingo.linked board matches 1 run function workshop/bingo/disp_linked with storage workshop:tmp bdisp
execute if score workshop.bingo.linked board matches 0 run function workshop/bingo/disp_unlinked with storage workshop:tmp bdisp
