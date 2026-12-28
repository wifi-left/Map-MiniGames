##
## 抢尾巴：调试入口说明
##
tellraw @s ["\n§6§l抢尾巴 调试入口\n§e/function tail_tag/debug/status §7- 查看状态/时间/人数/持有时间/颜色与尾巴状态\n§e/function tail_tag/debug/set_time {seconds:10} §7- 设置剩余秒数\n§e/function tail_tag/set_time {seconds:60} §7- 设置每局时长（下一场生效）\n§e以玩家执行：/execute as <玩家> run function tail_tag/debug/set_tail §7- 设置玩家持有尾巴\n§e以玩家执行：/execute as <玩家> run function tail_tag/debug/clear_tail §7- 清除玩家尾巴与保护状态\n§e以玩家执行：/execute as <玩家> run function tail_tag/debug/set_score {score:10} §7- 设置玩家持有时间分数\n§e以玩家执行：/execute as <玩家> run function tail_tag/debug/set_color {color:3} §7- 设置玩家颜色（1..16）\n§e/function tail_tag/debug/force_over §7- 强制结算当前对局\n§e/function tail_tag/debug/reset §7- 清场重置并返回等候大厅\n"]
