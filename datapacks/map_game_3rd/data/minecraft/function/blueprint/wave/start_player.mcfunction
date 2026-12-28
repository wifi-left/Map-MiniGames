##
## 蓝图筑造：波次开始时初始化一名上场玩家（档案 marker、在场标记、材料、急迫 IV）
##
# 兜底建档（正常已在 prepare_player 提前建立）；
# archive/activate 会登记 played、移除 pending 并标记在场
execute unless score @s blueprint.idx matches 1.. run function blueprint/archive/create
function blueprint/archive/activate
function blueprint/item/ensure
effect give @s minecraft:haste 2 3 true
