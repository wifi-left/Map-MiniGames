##
## 阳光守卫战：僵尸 cd 递减（#sunward.d.cd temp 已加载；写回实体 data.sunward.cd）
##
scoreboard players remove #sunward.d.cd temp 1
execute store result entity @s data.sunward.cd int 1 run scoreboard players get #sunward.d.cd temp
