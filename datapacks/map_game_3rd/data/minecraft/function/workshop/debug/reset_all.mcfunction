##
## 工坊大师：调试——重置全部 16 间工坊（容器/掉落物/节点/展示）并清空当前上场玩家物品
##
tellraw @a ["§e[工坊大师调试] 重置全部 16 间工坊并补满资源。"]
function workshop/station/ensure_markers
function workshop/station/reset_all
function workshop/display/spawn_all
execute as @a[team=workshop,scores={workshop.slot=0..15}] run clear @s
execute as @a[team=workshop,scores={workshop.slot=0..15}] run effect clear @s
execute as @a[team=workshop,scores={workshop.slot=0..15}] run function workshop/display/refresh_self
