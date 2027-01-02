##
## 盲盒拍卖会：成交揭晓（错误包装；宏，参数来自 storage auction:round）
##
$execute in minecraft:overworld run data modify entity @e[type=item_display,tag=auction.display.box,limit=1] item set value {id:"$(item_id)",count:1}
$execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.rarity,limit=1] text set value [{"text":"实际稀有度：","color":"gray"},{"text":"$(actual_name)","color":"$(actual_color)","bold":true},{"text":"（标签：$(label_name)）","color":"dark_gray"}]
$execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.status,limit=1] text set value [{"text":"【错误包装】","color":"red","bold":true},{"text":"标签：","color":"gray"},{"text":"$(label_name)","color":"$(label_color)"},{"text":" → 实际：","color":"gray"},{"text":"$(actual_name)","color":"$(actual_color)","bold":true},{"text":"！","color":"gray"},{"text":" ","color":"gray"},{"selector":"@a[team=auction,tag=auction.high,limit=1]","color":"yellow"},{"text":" 以 ","color":"gray"},{"score":{"name":"auction.price","objective":"board"},"color":"gold"},{"text":" 金币拍得 ","color":"gray"},{"text":"$(item_name)","color":"white","bold":true},{"text":"（价值 $(item_value) 金币）","color":"aqua"}]
