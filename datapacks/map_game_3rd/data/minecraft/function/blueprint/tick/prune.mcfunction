##
## 蓝图筑造：清理已掉线重连但档案已停用的上场玩家（移出本波为旁观，成绩保留）
## 由 tick/play 与 tick/reconcile 每 tick 对当前波次玩家调用；正常在场玩家档案 active=1 会直接跳过
##
execute unless score @s blueprint.idx matches 1.. run return 0
scoreboard players set blueprint.complete.ok board 0
scoreboard players operation blueprint.complete.idx board = @s blueprint.idx
execute in minecraft:overworld as @e[tag=blueprint.archive] if score @s blueprint.idx = blueprint.complete.idx board if score @s blueprint.active matches 1 run scoreboard players set blueprint.complete.ok board 1
execute if score blueprint.complete.ok board matches 1 run return 0
tag @s remove blueprint.wave
scoreboard players reset @s blueprint.slot
scoreboard players reset @s blueprint.sample
clear @s
effect clear @s
gamemode spectator @s
execute in minecraft:overworld run tp @s -627.5 -30 344.5 0 45
tellraw @s ["§7你已掉线离场，本波成绩已保留，请等待结算。"]
