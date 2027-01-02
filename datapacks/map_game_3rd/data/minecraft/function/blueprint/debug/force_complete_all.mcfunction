##
## 蓝图筑造：调试——强制所有当前波次上场玩家完成各自样板
##
execute unless score blueprint.state state matches 3 run return run tellraw @s ["§c[蓝图筑造调试] 仅波次进行中（state=3）可强制完成。"]
tellraw @a ["§e[蓝图筑造调试] 强制完成全部上场玩家的当前样板。"]
execute as @a[team=blueprint,scores={blueprint.slot=0..15}] run function blueprint/complete
