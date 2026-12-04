# 按 bw.mode board（1 起）取出地图条目
scoreboard players operation tmp.map.idx board = bw.mode board
scoreboard players remove tmp.map.idx board 1
execute store result storage bedwars:maps tmp.i int 1 run scoreboard players get tmp.map.idx board
function bedwars/resets/pick_index with storage bedwars:maps tmp
