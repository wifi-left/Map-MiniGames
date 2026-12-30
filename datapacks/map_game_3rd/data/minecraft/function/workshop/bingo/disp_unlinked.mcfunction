##
## 工坊大师：Bingo 展示台文本（未连线；宏参数 slot, done, lines, lsec, ltenth）
##
$execute in minecraft:overworld run data modify entity @e[type=text_display,tag=workshop.disp.text.s$(slot),limit=1] text set value [{"text":"【Bingo】","color":"gold","bold":true},{"text":"已点亮 $(done) / 25 格","color":"green","bold":true},{"text":" ｜ 尚未连成线","color":"yellow"},{"text":"\n右键指南针查看 5×5 表（悬停看要求与指引）","color":"gray"}]
