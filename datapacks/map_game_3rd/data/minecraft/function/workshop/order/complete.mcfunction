##
## 工坊大师：完成执行者当前订单（+1 完成数、加积分、记录用时、同步档案、反馈、刷新展示）
## 由交付台成功匹配或调试入口调用
##
execute if score workshop.team.cap board matches 2.. run return run function workshop/order/complete_group
function workshop/order/load_self
execute store result score workshop.tmp.add board run data get storage workshop:tmp cur.score
scoreboard players set @s workshop.cd 5
scoreboard players add @s workshop.done 1
scoreboard players operation @s workshop.score += workshop.tmp.add board
scoreboard players operation @s workshop.time = workshop.elapsed board
function workshop/archive/sync_self
playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
title @s title {"text":"交付成功！","color":"green","bold":true}
title @s subtitle [{"text":"积分 ","color":"gray"},{"score":{"name":"@s","objective":"workshop.score"},"color":"gold"},{"text":" ｜ 已完成 ","color":"gray"},{"score":{"name":"@s","objective":"workshop.done"},"color":"yellow"},{"text":" / ","color":"gray"},{"score":{"name":"workshop.order.count","objective":"board"},"color":"yellow"},{"text":" 单","color":"gray"}]
function workshop/display/refresh_self
