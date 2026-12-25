##
## 采蜜大作战：调试设置剩余秒数
## 用法：/function finder/collect/debug/set_time {seconds:10}
##
$scoreboard players set finder.time tick $(seconds)
$tellraw @s ["§a[采蜜大作战调试] 剩余时间已设为 $(seconds) 秒。"]
