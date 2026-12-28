##
## 赛车：调试入口列表
##
tellraw @s ["§6[赛车调试] §a可用入口："]
tellraw @s ["§7 /function car_race/debug/status §8- 查看状态与个人进度"]
tellraw @s ["§7 /function car_race/debug/set_laps {laps:1} §8- 设置圈数(1/2/3/5)"]
tellraw @s ["§7 /function car_race/debug/set_time {seconds:60} §8- 设置时长/当前剩余秒数"]
tellraw @s ["§7 /execute as <玩家> run function car_race/debug/set_speed {speed:400} §8- 设置速度"]
tellraw @s ["§7 /execute as <玩家> run function car_race/debug/set_lap {lap:2} §8- 设置完成圈数"]
tellraw @s ["§7 /execute as <玩家> run function car_race/debug/set_cp {cp:1} §8- 设置检查点进度(0/1/2)"]
tellraw @s ["§7 /execute as <玩家> run function car_race/debug/set_rank {rank:1} §8- 设置显示名次"]
tellraw @s ["§7 /execute as <玩家> run function car_race/debug/give_item {item:1} §8- 发道具(1冲刺 2护盾 3陷阱 4追踪 5烟雾)"]
tellraw @s ["§7 /execute as <玩家> run function car_race/debug/force_finish §8- 强制完赛"]
tellraw @s ["§7 /function car_race/debug/force_over §8- 强制结算"]
tellraw @s ["§7 /function car_race/debug/reset §8- 清场重置回等候大厅"]
