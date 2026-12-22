##
## 掉落：调试入口说明
##
tellraw @s ["\n§6§l掉落 调试入口\n§e/function platform_drop/debug/status §7- 查看状态/时间/人数/已转化水格/个人得分颜色\n§e/function platform_drop/debug/set_time {seconds:10} §7- 设置剩余秒数\n§e以玩家执行：/execute as <玩家> run function platform_drop/debug/set_color {color:3} §7- 设置玩家颜色（1..16）并刷新头饰\n§e/function platform_drop/debug/convert_cell {x:-367,y:-59,z:365,color:1} §7- 直接把指定水格转化为颜色羊毛并累计转化数\n§e/function platform_drop/debug/fill_water §7- 用 fill 将水池回填为水\n§e/function platform_drop/debug/force_over §7- 强制结算当前对局\n§e/function platform_drop/debug/reset §7- 清场重置并返回等候大厅\n"]
