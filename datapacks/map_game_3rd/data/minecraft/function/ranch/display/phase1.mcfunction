##
## 兽圈争霸：阶段一 HUD（剩余时间与双方捕获数）
##
execute as @a[team=ranch.red] run function minecraft:ranch/display/phase1_hud
execute as @a[team=ranch.blue] run function minecraft:ranch/display/phase1_hud
title @a[team=ranch] actionbar [{"text":"兽圈争霸 · 阶段一进行中（旁观）","color":"gray"}]
