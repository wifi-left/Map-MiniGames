##
## 盲盒拍卖会：准备阶段展示台占位
##
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.title,limit=1] text set value [{"text":"§6§l盲盒拍卖会 §7准备中"}]
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.category,limit=1] text set value [{"text":"类别线索：","color":"gray"},{"text":"？？？","color":"dark_gray","bold":true}]
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.rarity,limit=1] text set value [{"text":"稀有度标签：","color":"gray"},{"text":"？？？","color":"dark_gray","bold":true}]
execute in minecraft:overworld run data modify entity @e[type=item_display,tag=auction.display.box,limit=1] item set value {id:"minecraft:gray_shulker_box",count:1}
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.status,limit=1] text set value [{"text":"准备中：","color":"yellow"},{"score":{"name":"auction.time","objective":"board"},"color":"red"},{"text":" 秒后开始拍卖","color":"yellow"}]
