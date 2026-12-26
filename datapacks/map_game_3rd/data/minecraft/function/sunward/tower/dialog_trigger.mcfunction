##
## 阳光守卫战：处理装置操作对话的 trigger 结果（执行者 = 玩家 @s）
## trigger=1 升级；trigger=2 拆除
##
execute if score @s sunward.trigger matches 1 run function minecraft:sunward/tower/dlg_upgrade
execute if score @s sunward.trigger matches 2 run function minecraft:sunward/tower/dlg_dismantle
