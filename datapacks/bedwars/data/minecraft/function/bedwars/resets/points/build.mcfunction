# 起床战争：根据当前地图的定点配置生成床/生成器/商店文字/日期
# 调用者：utils:reset 的 setup（bedwars/resets/config.mcfunction 里指向这里）
# 配置：storage bedwars:points current（由 resets/start.mcfunction 按地图写入）
function bedwars/resets/points/build_beds
function bedwars/resets/points/build_spawns
function bedwars/resets/points/build_lists
execute if data storage bedwars:points current.date run function bedwars/resets/points/set_date with storage bedwars:points current
