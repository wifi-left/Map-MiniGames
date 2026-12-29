##
## 记忆配对：调试设置对局剩余秒数
## 用法：/function memory/debug/set_time {seconds:10}
##
$scoreboard players set memory.time board $(seconds)
$tellraw @s ["§a[记忆配对调试] 剩余时间已设为 $(seconds) 秒。"]
