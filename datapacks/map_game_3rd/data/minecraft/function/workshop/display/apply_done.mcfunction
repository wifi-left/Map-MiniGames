##
## 工坊大师：刷新指定工坊展示台为“全部订单完成”（宏，参数 slot）
##
$execute in minecraft:overworld run data modify entity @e[type=item_display,tag=workshop.disp.item.s$(slot),limit=1] item set value {id:"minecraft:nether_star",count:1}
$execute in minecraft:overworld run data modify entity @e[type=text_display,tag=workshop.disp.text.s$(slot),limit=1] text set value [{"text":"全部订单已完成！","color":"green","bold":true},{"text":" ｜ 保留完成数，等待本波结束。","color":"gray"}]
