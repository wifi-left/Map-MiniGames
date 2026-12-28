##
## 激流回旋：调试入口说明
##
tellraw @s ["\n§6§l激流回旋 调试入口\n§e/function riptide/debug/status §7- 查看状态/时间/圈数/参与者进度\n§e/function riptide/debug/set_laps {laps:5} §7- 设置圈数（1/2/3/5）\n§e/function riptide/debug/set_time {seconds:10} §7- 设置剩余秒数\n§e/execute as <玩家> run function riptide/debug/set_lap {lap:2} §7- 设置玩家完成圈数\n§e/execute as <玩家> run function riptide/debug/set_cp {cp:1} §7- 设置玩家当前检查点进度（0/1）\n§e/execute as <玩家> run function riptide/debug/force_finish §7- 强制玩家完赛并标记\n§e/execute as <玩家> run function riptide/debug/give_kit §7- 给玩家补发统一装备\n§e/function riptide/debug/force_over §7- 强制结算当前对局\n§e/function riptide/debug/reset §7- 清场重置并返回等候大厅\n"]
