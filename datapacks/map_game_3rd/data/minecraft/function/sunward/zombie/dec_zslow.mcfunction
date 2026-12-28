##
## 阳光守卫战：僵尸 zslow 递减（#sunward.d.zslow temp 已加载；写回实体 data.sunward.zslow）
##
scoreboard players remove #sunward.d.zslow temp 1
execute store result entity @s data.sunward.zslow int 1 run scoreboard players get #sunward.d.zslow temp
