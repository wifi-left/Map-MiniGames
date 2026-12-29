##
## 打地鼠：调试入口说明
##
tellraw @s ["\n§6§l打地鼠 调试入口\n§e/function whack/debug/status §7- 查看状态/时间/人数/洞口与个人分数、冷却\n§e/function whack/debug/set_time {seconds:10} §7- 设置对局剩余秒数\n§e/function whack/debug/set_limit {seconds:60} §7- 设置每局时长（仅空闲）\n§e以玩家执行：/execute as <玩家> run function whack/debug/set_score {score:5} §7- 设置玩家总分\n§e以玩家执行：/execute as <玩家> run function whack/debug/get_cd §7- 读取玩家冷却剩余刻\n§e以玩家执行：/execute as <玩家> run function whack/debug/set_cd {ticks:20} §7- 设置玩家冷却剩余刻\n§e/function whack/debug/force_spawn {slot:1,type:1} §7- 强制在指定洞口生成目标（type 1普通 2金色 3炸弹）\n§e/function whack/debug/force_despawn {slot:1} §7- 强制清除指定洞口目标\n§e/function whack/debug/show_rank §7- 立即公告当前前 3 名排行榜\n§e/function whack/debug/force_over §7- 强制整场结算\n§e/function whack/debug/reset §7- 清场重置并返回等候大厅\n"]
