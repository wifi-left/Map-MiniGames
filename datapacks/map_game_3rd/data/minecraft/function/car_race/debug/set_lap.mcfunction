##
## 赛车：调试设置玩家完成圈数
## 用法：/execute as <玩家> run function car_race/debug/set_lap {lap:2}
##
$scoreboard players set @s number $(lap)
$tellraw @s ["§a[赛车调试] 完成圈数已设为 $(lap)。"]
