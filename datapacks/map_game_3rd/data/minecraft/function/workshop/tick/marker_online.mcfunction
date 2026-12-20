##
## 工坊大师：掉线检测（执行者为档案 marker，仅 active=1 时调用）
## 若对应玩家已不在当前波次（掉线/离开），清理其工坊并停用档案
##
scoreboard players operation workshop.dc.idx board = @s workshop.idx
scoreboard players set workshop.dc.found board 0
execute as @a[tag=workshop.wave] if score @s workshop.idx = workshop.dc.idx board run scoreboard players set workshop.dc.found board 1
execute if score workshop.dc.found board matches 1 run return 0

scoreboard players set @s workshop.active 0
function workshop/display/neutral_self
function workshop/station/clear_by_self
tellraw @a[team=workshop] ["§7一名上场玩家已掉线，其工坊已清理（成绩保留）。"]
