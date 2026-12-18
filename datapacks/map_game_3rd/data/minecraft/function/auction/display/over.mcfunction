##
## 盲盒拍卖会：结算阶段展示台
##
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.title,limit=1] text set value [{"text":"§6§l盲盒拍卖会 §7最终排名"}]
execute in minecraft:overworld run data modify entity @e[type=text_display,tag=auction.display.status,limit=1] text set value [{"text":"拍卖会结束！感谢参与，5 秒后返回等候大厅。","color":"gold"}]
