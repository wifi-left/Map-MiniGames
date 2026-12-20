##
## 蓝图筑造：检查执行者玩家的档案 marker 是否处于在场状态（active=1），结果写入 blueprint.complete.ok
##
scoreboard players operation blueprint.complete.idx board = @s blueprint.idx
execute in minecraft:overworld as @e[tag=blueprint.archive] if score @s blueprint.idx = blueprint.complete.idx board if score @s blueprint.active matches 1 run scoreboard players set blueprint.complete.ok board 1
