##
## 盲盒拍卖会：成交后等待开箱的状态文字（盲盒仍保持关闭外观）
##
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.status,limit=1] text set value [{"text":"成交！","color":"green","bold":true},{"text":" ","color":"gray"},{"selector":"@a[team=auction,tag=auction.high,limit=1]","color":"yellow"},{"text":" 以 ","color":"gray"},{"score":{"name":"auction.price","objective":"board"},"color":"gold"},{"text":" 金币拍下盲盒！","color":"gray"},{"text":"\n即将开箱……","color":"yellow"}]
