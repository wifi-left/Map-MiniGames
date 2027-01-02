##
## 工坊大师：调试——重置执行者自己的工坊（清工作站/掉落物、补满资源、清玩家物品、刷新展示）
##
execute unless entity @s[team=workshop,scores={workshop.slot=0..15}] run return run tellraw @s ["§c[工坊大师调试] 只有当前波次上场玩家可以重置自己的工坊。"]
execute unless score @s workshop.slot matches 0..15 run return run tellraw @s ["§c[工坊大师调试] 当前玩家没有有效工坊。"]
function workshop/station/ensure_markers
function workshop/station/clear_by_self
clear @s
effect clear @s
function workshop/display/refresh_self
title @s title {"text":"工坊已重置","color":"yellow"}
tellraw @s ["§a[工坊大师调试] 已重置自己的工坊并补满资源（进度与完成数保留）。"]
