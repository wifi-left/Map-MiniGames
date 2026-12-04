# 起床战争：按配置列表生成生成器标记和商店文字
# 列表格式：生成器 {x,y,z,tag}；商店 {x,y,z,tag,text}
execute if data storage bedwars:points current.iron run data modify storage bedwars:points tmp.list set from storage bedwars:points current.iron
execute if data storage bedwars:points current.iron run function bedwars/resets/points/spawn_list
execute if data storage bedwars:points current.gold run data modify storage bedwars:points tmp.list set from storage bedwars:points current.gold
execute if data storage bedwars:points current.gold run function bedwars/resets/points/spawn_list
execute if data storage bedwars:points current.diamond run data modify storage bedwars:points tmp.list set from storage bedwars:points current.diamond
execute if data storage bedwars:points current.diamond run function bedwars/resets/points/spawn_list
execute if data storage bedwars:points current.emerald run data modify storage bedwars:points tmp.list set from storage bedwars:points current.emerald
execute if data storage bedwars:points current.emerald run function bedwars/resets/points/spawn_list
execute if data storage bedwars:points current.shops run data modify storage bedwars:points tmp.list set from storage bedwars:points current.shops
execute if data storage bedwars:points current.shops run function bedwars/resets/points/spawn_list
