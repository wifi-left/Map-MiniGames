# 起床战争：筛选单张地图（宏 $(i) = maps.list 的下标，0 起）
$data modify storage bedwars:maps tmp.entry set from storage bedwars:maps list[$(i)]
execute if data storage bedwars:maps tmp.entry{teams:8} run data modify storage bedwars:maps list8 append from storage bedwars:maps tmp.entry
