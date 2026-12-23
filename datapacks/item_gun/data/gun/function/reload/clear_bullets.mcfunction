# 补弹完成时逐发扣除匹配子弹（不使用 macro；按计划数量循环 clear 1）
scoreboard players set #gun.reload.got temp 0
scoreboard players set #gun.reload.remain temp 0
scoreboard players operation #gun.reload.remain temp = @s gun.reload.need
execute if score #gun.reload.remain temp matches 1.. run function gun:reload/clear_one_loop
return 1
