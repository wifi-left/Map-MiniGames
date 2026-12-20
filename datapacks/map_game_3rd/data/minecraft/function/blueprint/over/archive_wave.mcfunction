##
## 蓝图筑造：强制结算时归档仍在波次中的玩家（执行者为玩家）
##
execute if score @s blueprint.idx matches 1.. run function blueprint/archive/sync_self
execute if score @s blueprint.idx matches 1.. run function blueprint/archive/deactivate
clear @s
effect clear @s
