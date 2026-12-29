##
## 打地鼠：调试设置对局剩余秒数
## 用法：/function whack/debug/set_time {seconds:10}
##
$scoreboard players set whack.time board $(seconds)
$tellraw @s ["§a[打地鼠调试] 剩余时间已设为 $(seconds) 秒。"]
