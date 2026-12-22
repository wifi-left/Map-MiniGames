##
## 掉落：调试设置剩余秒数
## 用法：/function platform_drop/debug/set_time {seconds:10}
##
$scoreboard players set platform_drop.time board $(seconds)
$tellraw @s ["§a[掉落调试] 剩余时间已设为 $(seconds) 秒。"]
