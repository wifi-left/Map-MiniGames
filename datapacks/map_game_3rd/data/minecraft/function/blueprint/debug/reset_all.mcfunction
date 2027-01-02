##
## 蓝图筑造：调试——重置全部 16 个建造台（同时清空建筑区与参考区，并为当前波次玩家重新加载样板）
##
tellraw @a ["§e[蓝图筑造调试] 重置全部 16 个建造台的建筑区与参考区。"]
function blueprint/station/clear_all
execute as @a[team=blueprint,scores={blueprint.slot=0..15}] run function blueprint/station/load_sample
