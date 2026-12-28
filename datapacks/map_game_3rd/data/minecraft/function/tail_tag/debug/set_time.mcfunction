##
## 抢尾巴：调试设置剩余秒数
## 用法：/function tail_tag/debug/set_time {seconds:10}
##
$scoreboard players set tail_tag.time board $(seconds)
$tellraw @s ["§a[抢尾巴调试] 剩余时间已设为 $(seconds) 秒。"]
