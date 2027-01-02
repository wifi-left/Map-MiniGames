##
## 蓝图筑造：加入下一波等待队列并旁观（执行者为玩家）
##
scoreboard players reset @s blueprint.slot
scoreboard players add blueprint.qtail board 1
scoreboard players operation @s blueprint.q = blueprint.qtail board
clear @s
function blueprint/spec
tellraw @s ["§e蓝图筑造正在波次中，你已进入下一波等待队列，将旁观当前波次后再上场。"]
