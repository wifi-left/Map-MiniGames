##
## 蓝图筑造：中途离场的波次玩家清理（执行者为玩家）
##
execute if score @s blueprint.idx matches 1.. run function blueprint/archive/sync_self
execute if score @s blueprint.idx matches 1.. run function blueprint/archive/deactivate
execute if score @s blueprint.slot matches 0..15 run function blueprint/leave/clear_station
tag @s remove blueprint.wave
scoreboard players reset @s blueprint.slot
scoreboard players reset @s blueprint.sample
clear @s
effect clear @s
