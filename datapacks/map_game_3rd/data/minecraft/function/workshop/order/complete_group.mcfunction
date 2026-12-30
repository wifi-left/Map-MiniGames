##
## 工坊大师：组队（非 Bingo）模式下完成全队共享的当前订单（执行者为成功交付的玩家）
## 队伍档案 marker 为权威进度：done+1、score 加本单分、time 记录最后一单用时，再镜像给全部队友
##
function workshop/order/load_self
execute store result score workshop.tmp.add board run data get storage workshop:tmp cur.score
scoreboard players set @s workshop.cd 5
scoreboard players operation workshop.sync.idx board = @s workshop.idx

execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.sync.idx board run function workshop/group/complete_order_marker
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.sync.idx board run function workshop/group/mirror_marker

execute as @a[tag=workshop.session] if score @s workshop.idx = workshop.sync.idx board run function workshop/group/order_feedback
function workshop/display/refresh_self
