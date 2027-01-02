##
## 工坊大师：把执行者加入第一波名单并分配工坊槽位
##
scoreboard players operation @s workshop.slot = workshop.assign.slot board
scoreboard players reset @s workshop.q
scoreboard players reset @s workshop.idx
scoreboard players set @s workshop.done 0
scoreboard players set @s workshop.time 0
scoreboard players set @s workshop.cd 0
