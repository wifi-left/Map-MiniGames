##
## 激流回旋：调试设置剩余秒数
## 用法：/function riptide/debug/set_time {seconds:10}
##
$scoreboard players set riptide.time board $(seconds)
$tellraw @s ["§a[激流回旋调试] 剩余时间已设为 $(seconds) 秒。"]
