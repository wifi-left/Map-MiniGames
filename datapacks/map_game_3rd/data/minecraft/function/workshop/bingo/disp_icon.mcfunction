##
## 工坊大师：设置指定槽位展示台图标为指南针（宏参数 slot）
##
$execute in minecraft:overworld run data modify entity @e[type=item_display,tag=workshop.disp.item.s$(slot),limit=1] item set value {id:"minecraft:compass",count:1}
