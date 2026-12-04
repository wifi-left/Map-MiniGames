# 起床战争：重建地图缓存（地图总数 / 支持 8 队的地图列表）
# 由 maps/config 在 /reload 时调用，也可以手动 /function minecraft:bedwars/maps/rebuild

# 地图总数（选择器最大编号）
scoreboard players set bw.map.count board 0
execute if data storage bedwars:maps list[0] store result score bw.map.count board run data get storage bedwars:maps list

# 支持 8 队的地图单独存一份，供「8 队模式 + 随机地图」筛选
data modify storage bedwars:maps list8 set value []
scoreboard players set tmp.map.i board 0
function bedwars/maps/filter8

scoreboard players set bw.map.count8 board 0
execute if data storage bedwars:maps list8[0] store result score bw.map.count8 board run data get storage bedwars:maps list8
