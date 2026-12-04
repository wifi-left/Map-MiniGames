# 起床战争：递归消费 tmp.list，逐个生成配置项
execute unless data storage bedwars:points tmp.list[0] run return 0
data modify storage bedwars:points tmp.item set from storage bedwars:points tmp.list[0]
function bedwars/resets/points/spawn_item with storage bedwars:points tmp.item
data remove storage bedwars:points tmp.list[0]
function bedwars/resets/points/spawn_list
