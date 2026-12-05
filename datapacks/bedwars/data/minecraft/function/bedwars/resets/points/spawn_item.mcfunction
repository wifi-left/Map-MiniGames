# 起床战争：有 text 的是商店文字；有 team 的是带明确队伍归属的生成器；其余是全局生成器
execute if data storage bedwars:points tmp.item.text run function bedwars/resets/points/spawn_shop with storage bedwars:points tmp.item
execute unless data storage bedwars:points tmp.item.text if data storage bedwars:points tmp.item.team run function bedwars/resets/points/spawn_marker_team with storage bedwars:points tmp.item
execute unless data storage bedwars:points tmp.item.text unless data storage bedwars:points tmp.item.team run function bedwars/resets/points/spawn_marker with storage bedwars:points tmp.item
