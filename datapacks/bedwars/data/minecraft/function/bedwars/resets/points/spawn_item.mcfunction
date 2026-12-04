# 起床战争：有 text 的是商店文字，否则是生成器标记
execute if data storage bedwars:points tmp.item.text run function bedwars/resets/points/spawn_shop with storage bedwars:points tmp.item
execute unless data storage bedwars:points tmp.item.text run function bedwars/resets/points/spawn_marker with storage bedwars:points tmp.item
