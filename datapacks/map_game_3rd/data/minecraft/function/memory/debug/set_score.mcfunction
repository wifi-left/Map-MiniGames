##
## 记忆配对：调试设置玩家总分（执行者为玩家）
## 用法：/execute as <玩家> run function memory/debug/set_score {score:5}
##
$scoreboard players set @s number $(score)
$tellraw @s ["§a[记忆配对调试] 总分已设为 $(score)。"]
