##
## 盲盒拍卖会：新一轮展示（宏，参数来自 storage auction:round）
##
$execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.category,limit=1] text set value [{"text":"类别线索：","color":"gray"},{"text":"$(cat_name)","color":"$(cat_color)","bold":true}]
$execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.rarity,limit=1] text set value [{"text":"稀有度标签：","color":"gray"},{"text":"$(label_name)","color":"$(label_color)","bold":true}]
$execute in minecraft:overworld run data modify entity @e[type=item_display,tag=auction.display.box,limit=1] item set value {id:"$(label_box)",count:1}
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.title,limit=1] text set value [{"text":"§6§l盲盒拍卖会 §7第 "},{"score":{"name":"auction.round","objective":"board"},"color":"yellow"},{"text":"§7/","color":"gray"},{"score":{"name":"auction.rounds","objective":"board"},"color":"yellow"},{"text":"§7 轮"}]
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.status,limit=1] text set value [{"text":"盲盒已上架，等待出价……","color":"gray"}]
