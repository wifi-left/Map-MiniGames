##
## 兽圈争霸：阶段二 HUD（剩余时间与双方存活怪物数）
##
function minecraft:ranch/phase2/refresh_alive
execute as @a[team=ranch.red] run function minecraft:ranch/display/phase2_hud
execute as @a[team=ranch.blue] run function minecraft:ranch/display/phase2_hud
title @a[team=ranch] actionbar [{"text":"兽圈争霸 · 阶段二怪物对决（旁观）","color":"gray"}]
