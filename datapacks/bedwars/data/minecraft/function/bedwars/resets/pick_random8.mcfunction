# 只从「支持 8 队」的地图里随机一张
execute unless score bw.map.count8 board matches 1.. run return 0

scoreboard players operation tmp.map.n board = bw.map.count8 board
execute store result score tmp.map.r board run random value 1..1000000
scoreboard players operation tmp.map.r board %= tmp.map.n board
scoreboard players add tmp.map.r board 1

# 只取条目；bw.mode board 保持“随机”状态，不改成具体编号
scoreboard players remove tmp.map.r board 1
execute store result storage bedwars:maps tmp.i int 1 run scoreboard players get tmp.map.r board
function bedwars/resets/pick_index8 with storage bedwars:maps tmp
scoreboard players set tmp.map.random board 1
