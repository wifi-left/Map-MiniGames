##
## 幽匿潜行：调试设置剩余秒数
## 用法：/function sculk/debug/set_time {seconds:10}
##
$scoreboard players set sculk.time board $(seconds)
$tellraw @s ["§a[幽匿潜行调试] 剩余时间已设为 $(seconds) 秒。"]
