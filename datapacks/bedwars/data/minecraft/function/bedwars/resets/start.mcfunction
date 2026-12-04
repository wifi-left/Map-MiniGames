# 起床战争：根据 bw.mode board 选择地图，启动公共重置 API
# 具体清场 / 分批复制 / 收尾都在 utils:reset 里
execute unless score bw.state state matches -1 run return 0
# 抢占/中止上一轮未完成的重置（同时清理旧源区域 forceload）
function utils:reset/cancel
function bedwars/resets/config
# 选择当前地图的定点配置（bedwars/resets/points/config 在 load 时写入）
execute if score bw.mode board matches 1 run data modify storage bedwars:points current set from storage bedwars:points maps.mogu
execute if score bw.mode board matches 2 run data modify storage bedwars:points current set from storage bedwars:points maps.unnamed
execute if score bw.mode board matches 3 run data modify storage bedwars:points current set from storage bedwars:points maps.space
execute if score bw.mode board matches 4 run data modify storage bedwars:points current set from storage bedwars:points maps.special1
execute if score bw.mode board matches 5 run data modify storage bedwars:points current set from storage bedwars:points maps.glassworld
execute if score bw.mode board matches 6 run data modify storage bedwars:points current set from storage bedwars:points maps.siheyuan
execute if score bw.mode board matches 7.. run data modify storage bedwars:points current set from storage bedwars:points maps.shenjing
scoreboard players set bw.reset board 0
title @a[tag=bw.player] title ["\u00a7eReseting..."]
title @a[tag=bw.player] subtitle ["\u00a7e等待区块加载中... Loading chunks..."]

execute if score bw.mode board matches 1 run function utils:reset/start {map:"mogu"}
execute if score bw.mode board matches 2 run function utils:reset/start {map:"unnamed"}
execute if score bw.mode board matches 3 run function utils:reset/start {map:"space"}
execute if score bw.mode board matches 4 run function utils:reset/start {map:"special1"}
execute if score bw.mode board matches 5 run function utils:reset/start {map:"glassworld"}
execute if score bw.mode board matches 6 run function utils:reset/start {map:"siheyuan"}
execute if score bw.mode board matches 7.. run function utils:reset/start {map:"shenjing"}
