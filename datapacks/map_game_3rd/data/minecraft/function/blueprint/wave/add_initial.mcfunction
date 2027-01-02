##
## 蓝图筑造：把执行者加入第一波名单并分配建造台槽位
##
scoreboard players operation @s blueprint.slot = blueprint.assign.slot board
scoreboard players reset @s blueprint.q
scoreboard players reset @s blueprint.idx
scoreboard players set @s blueprint.done 0
scoreboard players set @s blueprint.time 0
scoreboard players set @s blueprint.sample 0
