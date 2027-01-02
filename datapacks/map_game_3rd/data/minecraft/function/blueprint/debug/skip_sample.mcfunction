##
## 蓝图筑造：调试——跳过执行者当前样板（清空建筑区与参考区并随机换下一张，不计完成数）
##
execute unless score blueprint.state state matches 3 run return run tellraw @s ["§c[蓝图筑造调试] 仅波次进行中（state=3）可跳过样板。"]
execute unless entity @s[team=blueprint,scores={blueprint.slot=0..15}] run return run tellraw @s ["§c[蓝图筑造调试] 只有当前波次上场玩家可以跳过样板。"]
execute unless score @s blueprint.slot matches 0..15 run return run tellraw @s ["§c[蓝图筑造调试] 当前玩家没有有效建造台。"]
function blueprint/station/load_sample
title @s title {"text":"已跳过样板","color":"yellow"}
tellraw @s ["§a[蓝图筑造调试] 已清空建筑区与参考区并随机更换当前样板（不计完成数）。"]
