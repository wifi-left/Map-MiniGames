##
## 工坊大师：确保执行者所在工坊槽位（slot）有一个 active=1 的队伍档案 marker
## 若尚无（本组第一位上场玩家）：创建 marker（含 cells/roster 初始数据），姓名入名册由 create 完成
## 若已存在（后续队友）：把自己的名字追加进 marker 名册；最后把玩家 idx/done/score/time 对齐到队伍 marker
##
scoreboard players operation workshop.dc.slot board = @s workshop.slot
scoreboard players set workshop.dc.found board 0
execute in minecraft:overworld as @e[tag=workshop.archive,scores={workshop.active=1}] if score @s workshop.slot = workshop.dc.slot board run function workshop/group/mark_found

execute if score workshop.dc.found board matches 0 run function workshop/archive/create
execute if score workshop.dc.found board matches 0 run scoreboard players operation workshop.dc.idx board = @s workshop.idx
execute if score workshop.dc.found board matches 1 run scoreboard players operation @s workshop.idx = workshop.dc.idx board
execute if score workshop.dc.found board matches 1 run function workshop/group/append_name

execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.dc.idx board run function workshop/group/marker_to_board
scoreboard players operation @s workshop.done = workshop.sync.done board
scoreboard players operation @s workshop.score = workshop.sync.score board
scoreboard players operation @s workshop.time = workshop.sync.time board
