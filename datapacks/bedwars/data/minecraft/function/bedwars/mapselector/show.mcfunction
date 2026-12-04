##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 大厅地图牌：按 bedwars:maps.list 的顺序显示（数据驱动，新增地图不用再改这里）
# bw.map = 0 / 越界 = 随机地图；1..count = maps.list 的第 bw.map 项

# 地图表变化后旧编号可能越界：当作随机处理
execute if score bw.map board > bw.map.count board run scoreboard players set bw.map board 0

execute if score bw.map board matches ..0 run data modify block -299 126 1710 front_text.messages[2] set value "\u00a74[随机地图]"
execute if score bw.map board matches 1.. run function bedwars/mapselector/show_entry_i
