##
## 盲盒拍卖会：开箱播报（正常包装；宏，参数来自 storage auction:round）
##
$tellraw @a[team=auction] [{"text":"\n\n","color":"white"},{"nbt":"host_prefix","storage":"auction:config","interpret":true},{"text":"开箱！","color":"gold","bold":true},{"text":"\n真实物品：","color":"white"},{"text":"$(item_name)","color":"white","bold":true},{"text":"\n稀有度：","color":"gray"},{"text":"$(actual_name)","color":"$(actual_color)"},{"text":"，价值 ","color":"white"},{"text":"$(item_value)","color":"aqua","bold":true},{"text":" 金币！\n\n","color":"white"}]
