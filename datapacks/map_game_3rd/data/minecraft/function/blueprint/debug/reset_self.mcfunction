##
## 蓝图筑造：调试——重置执行者自己的建造台（清空建筑区与参考区并重新加载样板）
##
execute unless entity @s[team=blueprint,scores={blueprint.slot=0..15}] run return run tellraw @s ["§c[蓝图筑造调试] 只有当前波次上场玩家可以重置自己的建造台。"]
execute unless score @s blueprint.slot matches 0..15 run return run tellraw @s ["§c[蓝图筑造调试] 当前玩家没有有效建造台。"]
function blueprint/station/load_sample
title @s title {"text":"建造台已重置","color":"yellow"}
tellraw @s ["§a[蓝图筑造调试] 已清空建筑区与参考区并重新加载样板（不计完成数）。"]
