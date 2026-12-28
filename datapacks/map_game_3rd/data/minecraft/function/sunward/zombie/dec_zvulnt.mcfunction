##
## 阳光守卫战：僵尸 zvulnt 递减（#sunward.d.zvulnt temp 已加载；写回实体 data.sunward.zvulnt）
##
scoreboard players remove #sunward.d.zvulnt temp 1
execute store result entity @s data.sunward.zvulnt int 1 run scoreboard players get #sunward.d.zvulnt temp
execute if score #sunward.d.zvulnt temp matches 0 run data modify entity @s data.sunward.zvuln set value 0
