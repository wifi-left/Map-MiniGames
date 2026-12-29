##
## 打地鼠：调试设置玩家总分（执行者为玩家）
## 用法：/execute as <玩家> run function whack/debug/set_score {score:5}
##
$scoreboard players set @s number $(score)
$tellraw @s ["§a[打地鼠调试] 总分已设为 $(score)。"]
