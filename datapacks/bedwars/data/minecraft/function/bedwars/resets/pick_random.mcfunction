# 随机地图入口：8 队模式下，如果存在支持 8 队的地图，就只在那些地图里随机
scoreboard players set tmp.map.random board 0
execute if score bw.teamcount state matches 8 if score bw.map.count8 board matches 1.. run function bedwars/resets/pick_random8
execute if score bw.teamcount state matches 8 if score bw.map.count8 board matches 1.. run scoreboard players set tmp.map.random board 1

# 其它情况（满编 / 2/4 队 / 8 队但没有 8 队地图）从全部地图里随机
execute if score tmp.map.random board matches 0 run function bedwars/resets/pick_random_all
