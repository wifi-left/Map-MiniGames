##
## 蓝图筑造：调试——强制完成执行者当前样板（仅波次进行中且执行者为上场玩家）
##
execute unless score blueprint.state state matches 3 run return run tellraw @s ["§c[蓝图筑造调试] 仅波次进行中（state=3）可强制完成。"]
execute unless entity @s[team=blueprint,scores={blueprint.slot=0..15}] run return run tellraw @s ["§c[蓝图筑造调试] 只有当前波次上场玩家可以强制完成（请以该玩家身份执行）。"]
execute unless score @s blueprint.slot matches 0..15 run return run tellraw @s ["§c[蓝图筑造调试] 当前玩家没有有效建造台。"]
function blueprint/complete
tellraw @s ["§a[蓝图筑造调试] 已强制完成当前样板。"]
