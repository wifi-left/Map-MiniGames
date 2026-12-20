##
## 工坊大师：新开一场（先强制加载 4×4 工坊区域，等待区块就绪后再初始化）
## 由 workshop/trystart 调用（执行者可为玩家或服务器）
##
scoreboard players set workshop.state state 1
execute in minecraft:overworld run forceload add -622 405 -535 492
title @a[team=workshop] title {"text":"工坊大师","color":"gold","bold":true}
title @a[team=workshop] subtitle {"text":"正在加载工坊场地…","color":"yellow"}
