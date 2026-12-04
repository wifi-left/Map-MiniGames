# 起床战争：筛选出 teams = 8 的地图（递归扫描 maps.list）
execute if score tmp.map.i board >= bw.map.count board run return 0

execute store result storage bedwars:maps tmp.i int 1 run scoreboard players get tmp.map.i board
function bedwars/maps/filter8_step with storage bedwars:maps tmp

scoreboard players add tmp.map.i board 1
function bedwars/maps/filter8
