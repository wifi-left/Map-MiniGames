##
## 工坊大师：掉线/离场检测（执行者为档案 marker，仅 active=1 时调用）
## 若对应玩家已不在当前波次（掉线/离开/被移出），复位展示并清理其工坊，同时停用档案（成绩保留）
## 准备/过渡阶段的 pending 档案同样由此清理，避免残留工坊与展示被后续波次误复用
##
scoreboard players operation workshop.dc.idx board = @s workshop.idx
scoreboard players set workshop.dc.found board 0
execute as @a[team=workshop,scores={workshop.slot=0..15}] if score @s workshop.idx = workshop.dc.idx board run scoreboard players set workshop.dc.found board 1
execute if score workshop.dc.found board matches 1 run return 0

scoreboard players set @s workshop.active 0
function workshop/display/neutral_self
function workshop/station/clear_by_self
tellraw @a[team=workshop] ["§7有上场队伍/玩家已全部离场或掉线，其工坊已清理（成绩保留）。"]
