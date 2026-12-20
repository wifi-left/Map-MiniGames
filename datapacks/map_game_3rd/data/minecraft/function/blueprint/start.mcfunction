##
## 蓝图筑造：新开一场（先强制加载 4×4 建造台区域，等待区块就绪后再初始化）
## 由 blueprint/trystart 调用（执行者可为玩家或服务器）
##
scoreboard players set blueprint.state state 1
execute in minecraft:overworld run forceload add -693 301 -562 388
title @a[team=blueprint] title {"text":"蓝图筑造","color":"gold","bold":true}
title @a[team=blueprint] subtitle {"text":"正在加载建造台场地…","color":"yellow"}
