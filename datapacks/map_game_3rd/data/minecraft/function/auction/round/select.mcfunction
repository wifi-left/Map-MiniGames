##
## 盲盒拍卖会：从配置表读取盲盒物品与显示信息（宏，参数来自 storage auction:round）
##
$data modify storage auction:round item_id set from storage auction:config items[$(index)].item
$data modify storage auction:round item_name set from storage auction:config items[$(index)].name
$data modify storage auction:round item_value set from storage auction:config items[$(index)].value
$data modify storage auction:round cat_name set from storage auction:config cats[$(cat)].name
$data modify storage auction:round cat_color set from storage auction:config cats[$(cat)].color
$data modify storage auction:round label_name set from storage auction:config rarities[$(label)].name
$data modify storage auction:round label_color set from storage auction:config rarities[$(label)].color
$data modify storage auction:round label_box set from storage auction:config rarities[$(label)].box
$data modify storage auction:round actual_name set from storage auction:config rarities[$(actual)].name
$data modify storage auction:round actual_color set from storage auction:config rarities[$(actual)].color
