# 起床战争：根据 bw.mode board 选择地图，启动公共重置 API
# 具体清场 / 分批复制 / 收尾都在 utils:reset 里
# bw.mode board 存的是地图编号（1..maps.list 长度）；0 / 越界 = 随机
execute unless score bw.state state matches -1 run return 0
# 抢占/中止上一轮未完成的重置（同时清理旧源区域 forceload）
function utils:reset/cancel
function bedwars/resets/config

# 解析随机地图（8 队模式优先只从支持 8 队的地图里随机；没有 8 队地图时退回全部地图）
scoreboard players set tmp.map.random board 0
execute if score bw.mode board matches ..0 run function bedwars/resets/pick_random
execute if score bw.mode board > bw.map.count board run function bedwars/resets/pick_random
execute if score tmp.map.random board matches 0 if score bw.mode board matches 1.. if score bw.map.count board matches 1.. run function bedwars/resets/pick_index_start

# 应用地图：写入定点配置 + 启动复制
function bedwars/resets/apply_current with storage bedwars:maps current

# 记录本局实际队伍数（min(模式请求, 地图上限)）
function bedwars/resets/team_limits

scoreboard players set bw.reset board 0
title @a[tag=bw.player] title ["\u00a7eReseting..."]
title @a[tag=bw.player] subtitle ["\u00a7e等待区块加载中... Loading chunks..."]
