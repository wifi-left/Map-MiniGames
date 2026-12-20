##
## 工坊大师：刷新指定工坊展示台（宏，参数来自 cur：slot/name/guide/next/icon/tier_name）
##
$execute in minecraft:overworld run data modify entity @e[type=item_display,tag=workshop.disp.item.s$(slot),limit=1] item set from storage workshop:tmp cur.icon
$execute in minecraft:overworld run data modify entity @e[type=text_display,tag=workshop.disp.text.s$(slot),limit=1] text set value [{"text":"【","color":"gray"},{"text":"$(tier_name)","color":"aqua"},{"text":"】","color":"gray"},{"text":"当前订单：","color":"gold","bold":true},{"text":"$(name)","color":"yellow","bold":true},{"text":" ｜ 指引：","color":"aqua"},{"text":"$(guide)","color":"white"},{"text":" ｜ 下一单：","color":"gray"},{"text":"$(next)","color":"light_purple"}]
