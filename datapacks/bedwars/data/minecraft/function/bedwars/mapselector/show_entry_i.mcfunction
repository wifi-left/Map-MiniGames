# 地图选择器：把 bw.map（1 起）换算成 maps.list 的下标（0 起）
scoreboard players operation tmp.map.idx board = bw.map board
scoreboard players remove tmp.map.idx board 1
execute store result storage bedwars:mapsel i int 1 run scoreboard players get tmp.map.idx board
function bedwars/mapselector/show_entry_pick with storage bedwars:mapsel
