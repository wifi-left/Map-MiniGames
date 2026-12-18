##
## 盲盒拍卖会：流拍展示
##
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.status,limit=1] text set value [{"text":"流拍！","color":"red","bold":true},{"text":"无人出价，本盲盒作废。","color":"gray"}]
