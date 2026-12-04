# 地图选择器：把地图名写到大厅告示牌（宏 $(name) = 注册表里的显示名，含 § 颜色码）
$data modify block -299 126 1710 front_text.messages[2] set value "$(name)"
