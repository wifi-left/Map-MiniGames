##
## 兽圈争霸：阶段二 HUD（剩余时间与双方存活怪物数）
##
function minecraft:ranch/phase2/refresh_alive
title @a[tag=ranch.play] actionbar [{"text":"阶段二 剩余 ","color":"gray"},{"score":{"name":"ranch.time","objective":"board"},"color":"yellow"},{"text":"s  ","color":"gray"},{"text":"红存活 ","color":"red"},{"score":{"name":"ranch.alive.red","objective":"board"},"color":"red"},{"text":"  ","color":"gray"},{"text":"蓝存活 ","color":"blue"},{"score":{"name":"ranch.alive.blue","objective":"board"},"color":"blue"}]
title @a[team=ranch,tag=!ranch.play] actionbar [{"text":"兽圈争霸 · 阶段二怪物对决（旁观）","color":"gray"}]
