##
## 蓝图筑造：掉线检测（执行者为档案 marker，仅 active=1 时调用）
## 若对应玩家已不在当前波次（掉线/离开），清空其建造台并停用档案
##
scoreboard players operation blueprint.dc.idx board = @s blueprint.idx
scoreboard players set blueprint.dc.found board 0
execute as @a[tag=blueprint.wave] if score @s blueprint.idx = blueprint.dc.idx board run scoreboard players set blueprint.dc.found board 1
execute if score blueprint.dc.found board matches 1 run return 0

scoreboard players set @s blueprint.active 0
function blueprint/leave/clear_station
tellraw @a[team=blueprint] ["§7一名上场玩家已掉线，其建造台已清空（成绩保留）。"]
