##
## 兽圈争霸：阶段一 HUD（剩余时间与双方捕获数）
##
title @a[tag=ranch.play] actionbar [{"text":"阶段一 剩余 ","color":"gray"},{"score":{"name":"ranch.time","objective":"board"},"color":"yellow"},{"text":"s  ","color":"gray"},{"text":"红捕获 ","color":"red"},{"score":{"name":"ranch.captured.red","objective":"board"},"color":"red"},{"text":"  ","color":"gray"},{"text":"蓝捕获 ","color":"blue"},{"score":{"name":"ranch.captured.blue","objective":"board"},"color":"blue"}]
title @a[team=ranch,tag=!ranch.play] actionbar [{"text":"兽圈争霸 · 阶段一进行中（旁观）","color":"gray"}]
