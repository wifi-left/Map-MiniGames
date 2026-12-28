##
## 抢尾巴：调试设置玩家持有时间分数（执行者为玩家）
## 用法：/execute as <玩家> run function tail_tag/debug/set_score {score:10}
##
$scoreboard players set @s number $(score)
$tellraw @s ["§a[抢尾巴调试] 持有时间已设为 $(score) 秒。"]
