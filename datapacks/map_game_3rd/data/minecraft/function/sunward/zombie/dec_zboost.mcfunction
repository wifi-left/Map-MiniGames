##
## 阳光守卫战：僵尸 zboost 递减（#sunward.d.zboost temp 已加载；写回实体 data.sunward.zboost）
##
scoreboard players remove #sunward.d.zboost temp 1
execute store result entity @s data.sunward.zboost int 1 run scoreboard players get #sunward.d.zboost temp
