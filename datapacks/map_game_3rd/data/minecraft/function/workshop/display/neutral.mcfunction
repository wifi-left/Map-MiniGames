##
## 工坊大师：刷新指定工坊展示台为等待状态（宏，参数 slot）
##
$execute in minecraft:overworld run data modify entity @e[type=item_display,tag=workshop.disp.item.s$(slot),limit=1] item set value {id:"minecraft:clock",count:1}
$execute in minecraft:overworld run data modify entity @e[type=text_display,tag=workshop.disp.text.s$(slot),limit=1] text set value [{"text":"等待订单…\n右键展示台图标查看详情","color":"gray"}]
