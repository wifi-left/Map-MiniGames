##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
function minecraft:bedwars/totalpeople
execute unless score bw.pink state matches 1 run return 0
execute if score bd.pink state matches 1 run return 0

execute store result storage minecraft:temp info_count int 1 run scoreboard players get bw.pink tick
data merge storage minecraft:temp {info_message:"§d粉§8 §r粉队: §a",info_from:"bw.pink"}
function minecraft:bedwars/during/updateinfo/connect_info with storage minecraft:temp
