##
## 盲盒拍卖会：开箱播报（错误包装；宏，参数来自 storage auction:round）
##
$tellraw @a[team=auction] [{"text":"\n\n","color":"white"},{"nbt":"host_prefix","storage":"auction:config","interpret":true},{"text":"开箱！","color":"gold","bold":true},{"text":"\n真实物品：","color":"white"},{"text":"$(item_name)","color":"white","bold":true},{"text":"，价值 ","color":"white"},{"text":"$(item_value)","color":"aqua","bold":true},{"text":" 金币！\n","color":"white"},{"text":"等等——标签是 ","color":"gray"},{"text":"$(label_name)","color":"$(label_color)"},{"text":"，实际却是 ","color":"gray"},{"text":"$(actual_name)","color":"$(actual_color)"},{"text":"，这是 ","color":"gray"},{"text":"错误包装！\n\n","color":"red","bold":true}]
