##
## 节日游戏：调试设置玩家春节总分（执行者为玩家）
## 用法：/execute as <玩家> run function festival/debug/set_score {score:5}
##
$scoreboard players set @s number $(score)
$tellraw @s ["§a[节日游戏调试] 总分已设为 $(score)。"]
