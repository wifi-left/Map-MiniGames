##
## 工坊大师：Bingo 模式下上场玩家的 Actionbar（玩家执行）
##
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

execute store result storage workshop:tmp bhud.sec int 1 run scoreboard players get workshop.hud.sec board
execute store result storage workshop:tmp bhud.done int 1 run scoreboard players get @s workshop.done
execute store result storage workshop:tmp bhud.lines int 1 run scoreboard players get workshop.bingo.lines board
execute store result storage workshop:tmp bhud.lsec int 1 run scoreboard players get workshop.bingo.lsec board
execute store result storage workshop:tmp bhud.ltenth int 1 run scoreboard players get workshop.bingo.ltenth board

execute if score workshop.bingo.linked board matches 1 run function workshop/hud/bingo_linked with storage workshop:tmp bhud
execute if score workshop.bingo.linked board matches 0 run function workshop/hud/bingo_unlinked with storage workshop:tmp bhud
