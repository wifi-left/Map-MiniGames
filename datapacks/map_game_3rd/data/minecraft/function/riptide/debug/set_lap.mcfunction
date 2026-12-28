##
## 激流回旋：调试设置玩家完成圈数（存公共 number 计分板）
## 用法：/execute as <玩家> run function riptide/debug/set_lap {lap:2}
##
$scoreboard players set @s number $(lap)
$tellraw @s ["§a[激流回旋调试] 完成圈数已设为 $(lap)。"]
