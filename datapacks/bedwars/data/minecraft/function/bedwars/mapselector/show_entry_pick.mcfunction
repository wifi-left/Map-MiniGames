# 地图选择器：取出 maps.list 的第 $(i) 项（宏 $(i) = 0 起下标）
$data modify storage bedwars:mapsel entry set from storage bedwars:maps list[$(i)]
function bedwars/mapselector/show_entry with storage bedwars:mapsel entry
