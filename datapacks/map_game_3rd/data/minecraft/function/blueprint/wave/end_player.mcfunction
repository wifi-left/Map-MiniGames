##
## 蓝图筑造：波次结束时归档单名上场玩家并转为旁观（执行者为玩家）
##
execute if score @s blueprint.idx matches 1.. run function blueprint/archive/sync_self
execute if score @s blueprint.idx matches 1.. run function blueprint/archive/deactivate
tag @s remove blueprint.wave
scoreboard players reset @s blueprint.slot
scoreboard players reset @s blueprint.sample
clear @s
effect clear @s
gamemode spectator @s
execute in minecraft:overworld run tp @s -627.5 -30 344.5 0 45
