##
## 蓝图筑造：掉线/离场检测（执行者为档案 marker，仅 active=1 时调用）
## 若对应玩家已不在当前波次（掉线/离场/被移出），清空其建造台并停用档案（成绩保留）
## 准备/过渡阶段的 pending 档案同样由此清理，避免残留建造台被后续波次误复用
##
scoreboard players operation blueprint.dc.idx board = @s blueprint.idx
scoreboard players set blueprint.dc.found board 0
execute as @a[team=blueprint,scores={blueprint.slot=0..15}] if score @s blueprint.idx = blueprint.dc.idx board run scoreboard players set blueprint.dc.found board 1
execute if score blueprint.dc.found board matches 1 run return 0

scoreboard players set @s blueprint.active 0
function blueprint/leave/clear_station
tellraw @a[team=blueprint] ["§7一名上场玩家已离场/掉线，其建造台已清空（成绩保留）。"]
